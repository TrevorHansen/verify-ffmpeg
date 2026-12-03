#!/usr/bin/env python3
"""Per-module dependency scan and full native compilation for explicit Dune rules.

Paths are relative to the lexical request parent, including when Dune symlinks
that request to a source-tree JSON. No recursive build or generation occurs.
"""
from __future__ import annotations
import argparse
import json
import os
from pathlib import Path
import re
import resource
import subprocess
import sys
sys.dont_write_bytecode = True


def lexical(path, parent):
    return Path(os.path.abspath(os.path.join(str(parent), str(path))))


def request(path):
    filename = Path(os.path.abspath(path))  # Deliberately not Path.resolve().
    data = json.loads(filename.read_text())
    base = filename.parent
    source = lexical(data['source'], base)
    build_root = lexical(data.get('build_root', '..'), base)
    cwd = lexical(data['working_directory'], base) if 'working_directory' in data else build_root
    command = list(data['command'])
    if len(command) < 2 or command[1] not in ('compile', 'c'):
        raise ValueError('command must be full rocq compile argv, without a source')
    if any(not isinstance(x, str) for x in command):
        raise ValueError('command arguments must be strings')
    if '/' in command[0]:
        command[0] = str(lexical(command[0], base))
    path_flags = {'-Q', '-R', '-I', '-nI', '-include', '-native-output-dir', '-coqlib'}
    for index in range(2, len(command)):
        if command[index - 1] in path_flags:
            command[index] = str(lexical(command[index], base))
    forbidden = {'-vos', '-vok', '-vio', '-quick', '-schedule-vio-checking',
                 '-schedule-vio2vo', '-type-in-type', '-noglob', '-no-glob',
                 '-o', '-output-directory', '-dump-glob'}
    for index, token in enumerate(command[2:], 2):
        if token in forbidden or any(token.startswith(flag + '=') for flag in forbidden):
            raise ValueError('Not a full native object compilation: ' + token)
        if token == '-async-proofs' and (index + 1 == len(command) or command[index + 1] != 'off'):
            raise ValueError('Only explicit off is accepted for -async-proofs')
        if token.endswith(('.v', '.vo', '.vos', '.vio')):
            raise ValueError('command must not contain a source/object argument: ' + token)
    if source.suffix != '.v':
        raise ValueError('source must be a .v file')
    return data, base, source, build_root, cwd, command


def dep_command(command, source):
    result = [command[0], 'dep', '-boot', '-w', '@module-not-found', '-dyndep', 'opt']
    index = 2
    while index < len(command):
        flag = command[index]
        arity = 2 if flag in ('-Q', '-R') else 1 if flag in ('-I', '-coqlib') else 0
        if arity:
            if index + arity >= len(command):
                raise ValueError('Incomplete dependency path flag: ' + flag)
            result += command[index:index + arity + 1]
            index += arity + 1
        else:
            index += 1
    result.append(str(source))
    return result


def rhs_tokens(line):
    """Parse one Make-style dependency RHS, including escaped spaces/colons."""
    split = None
    escaped = False
    for index, char in enumerate(line):
        if escaped:
            escaped = False
        elif char == '\\':
            escaped = True
        elif char == ':':
            split = index
            break
    if split is None:
        if not line.strip():
            return []
        raise ValueError('Unexpected rocq dep output line: ' + line[:300])
    result = []
    token = []
    escaped = False
    for char in line[split + 1:]:
        if escaped:
            token.append(char)
            escaped = False
        elif char == '\\':
            escaped = True
        elif char.isspace():
            if token:
                result.append(''.join(token))
                token = []
        else:
            token.append(char)
    if escaped:
        raise ValueError('Dangling escape in rocq dep output')
    if token:
        result.append(''.join(token))
    return [token.replace('$$', '$') for token in result]


def dependencies(stdout, cwd, build_root, depfile):
    lines = re.sub(r'\\\r?\n[ \t]*', ' ', stdout).splitlines()
    result = set()
    for line in lines:
        for token in rhs_tokens(line):
            if token.endswith(('.vos', '.vio')):
                raise ValueError('Quick proof object in dependency scan: ' + token)
            if not token.endswith(('.vo', '.hex', '.cmxs')):
                continue
            if '$(' in token or '${' in token:
                raise ValueError('Unexpanded Make variable in dependency: ' + token)
            path = lexical(token, cwd)
            if path.is_relative_to(build_root):
                result.add(os.path.relpath(path, depfile.parent))
            else:
                result.add(str(path))
    return sorted(result)


def execute(command, cwd, log, reject_missing_module=False):
    log.parent.mkdir(parents=True, exist_ok=True)
    header = 'COMMAND ' + json.dumps(command) + '\nWORKING_DIRECTORY ' + str(cwd) + '\n'
    if reject_missing_module:
        result = subprocess.run(command, cwd=cwd, capture_output=True, text=True)
        log.write_text(header + 'STDOUT\n' + result.stdout + '\nSTDERR\n' + result.stderr)
        # Rocq 9.2 dep prints this warning yet exits zero even with -w @... .
        if 'module-not-found' in result.stderr:
            raise RuntimeError('Unresolved Rocq dependency (scanner returned ' + str(result.returncode) + '): ' + str(log))
        stdout = result.stdout
    else:
        # Keep long proof progress observable and avoid buffering large -time logs.
        with log.open('w') as stream:
            stream.write(header + 'COMBINED_OUTPUT\n')
            stream.flush()
            result = subprocess.run(command, cwd=cwd, stdout=stream, stderr=subprocess.STDOUT)
        stdout = ''
    if result.returncode:
        raise RuntimeError('Rocq action failed with exit ' + str(result.returncode) + ': ' + str(log))
    return stdout


def write_changed(filename, text):
    filename.parent.mkdir(parents=True, exist_ok=True)
    if not filename.exists() or filename.read_text() != text:
        temporary = filename.with_name(filename.name + '.tmp-' + str(os.getpid()))
        temporary.write_text(text)
        os.replace(temporary, filename)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=('deps', 'compile'))
    parser.add_argument('--request', type=Path, required=True)
    args = parser.parse_args()
    data, base, source, build_root, cwd, command = request(args.request)
    resource.setrlimit(resource.RLIMIT_STACK, (-1, -1))
    if not source.is_file():
        raise ValueError('Missing generated source: ' + str(source))
    if args.action == 'deps':
        depfile = lexical(data['depfile'], base)
        log = lexical(data['dep_log'], base)
        stdout = execute(dep_command(command, source), cwd, log, reject_missing_module=True)
        paths = dependencies(stdout, cwd, build_root, depfile)
        write_changed(depfile, '(' + '\n '.join(json.dumps(p) for p in paths) + ')\n')
        print('Dependency scan:', source, '->', depfile, '(' + str(len(paths)) + ' inputs)')
    else:
        log = lexical(data['compile_log'], base)
        execute(command + [str(source)], cwd, log)
        expected = [source.with_suffix('.vo'), source.with_suffix('.glob'),
                    source.with_name('.' + source.stem + '.aux')]
        missing = [str(p) for p in expected if not p.is_file()]
        if missing or source.with_suffix('.vo').stat().st_size == 0:
            raise RuntimeError('Full native outputs missing/empty: ' + ', '.join(missing or [str(expected[0])]))
        print('Full native object:', source.with_suffix('.vo'))


if __name__ == '__main__':
    try:
        main()
    except (ValueError, RuntimeError, OSError) as error:
        print(str(error), file=sys.stderr)
        raise SystemExit(1)
