"""Write a harness's per-function code tables: lib/Text/<origin>/<function>.v, one per function a proof of the program
may step through, and lib/Text/All.v, which collects them for ZImage.v.

The functions are the program's reachable code (reach.py's closure from _start and the init and fini arrays, with its
cuts: "entry_funcs") together with every function the address sheet names.  Each file computes its function's piece of
the code table (build_table over the function's instructions) and proves it valid (table_ok); All.v lists the pieces
and proves them all valid, and ZImage.v merges them with tunion.

File names: the function's name, in a folder for where its code comes from (its source lines in the symbol fact):
avcodec, avutil, swresample, harness (the fuzz target's source), driver (the recipe's src/), libc (no line table:
musl and compiler-rt).  A name several functions share gets the source file's stem, or else the first characters of
the function's masked hash, as a suffix; a name that is a Rocq keyword gets the suffix _fn.  A function's other names
(aliases at the same address) are listed in its file's header.

With --groups N the functions are packed into about N files instead of one each (whole functions, one origin folder
per file, balanced by instruction count): each file costs a fixed ~0.6-2 s to load the image and libraries, so one
file per function spends most of its time loading. Each function's piece keeps its own name (t_<function>), and each
file's header lists the functions it holds.

usage: python3 -I gen_text.py <symbols.tsv> <reach.json> <YAddr.v> <project> <harness> <harness lib dir> [--groups N]
"""
import bisect
import collections
import json
import os
import re
import shutil
import sys

tsv, reach_json, yaddr, project, harness, lib = sys.argv[1:7]
GROUPS = int(sys.argv[sys.argv.index("--groups") + 1]) if "--groups" in sys.argv else 0
LIB = "OSSVerify.Proofs.%s.%s.lib" % (project, harness)
STMT = "OSSVerify.%s.%s" % (project, harness)
KEYWORDS = {"Axiom", "CoFixpoint", "Definition", "Fixpoint", "Hypothesis", "Parameter", "Prop", "SProp", "Set",
            "Theorem", "Type", "Variable", "as", "at", "by", "cofix", "else", "end", "exists", "exists2", "fix", "for",
            "forall", "fun", "if", "in", "let", "match", "return", "then", "using", "where", "with", "All"}

# every function of the symbol fact, with the extent a size-0 one (an assembly routine) runs to
rows = [l.rstrip("\n").split("\t") for l in open(tsv) if not l.startswith("#")]
secs = {r[0]: (int(r[2], 16), int(r[3])) for r in rows if r[1] == "section"}
funcs = collections.defaultdict(list)       # address -> [(name, size, masked, lines)]
for r in rows:
    if r[1] == "func":
        funcs[int(r[2], 16)].append((r[0], int(r[3]), r[5], r[6]))
starts = sorted(funcs)
tlo, tsz = secs[".text"]


def extent(a):
    s = max(x[1] for x in funcs[a])
    if s == 0:
        i = bisect.bisect_right(starts, a)
        s = (starts[i] if i < len(starts) else tlo + tsz) - a
    return s


def canonical(a):
    names = sorted({x[0] for x in funcs[a]}, key=lambda n: (len(n), n))
    return names[0], names[1:]


by_name = {}
for a in starts:
    for x in funcs[a]:
        by_name.setdefault(x[0], []).append(a)

# which functions: the reachable code, and every function the address sheet names
d = json.load(open(reach_json))
want = set()
for n in d["entry_funcs"]:
    want.update(by_name.get(n, []))
named = set(re.findall(r"^Notation [A-Z]X_(\w+?)(?:_end)? :=", open(yaddr).read(), re.M))
for n in named:
    for cand in (n, "_" + n, "__" + n):
        if cand in by_name and len(by_name[cand]) == 1:
            want.add(by_name[cand][0])
want = sorted(a for a in want if extent(a) > 0)


def origin(lines):
    if lines == "-":
        return "libc"
    first = re.sub(r"^\./", "", lines.split(",")[0].split(":")[0])
    if first.startswith("src/"):
        return "driver"
    if first.startswith("build/lib/") or "/src/tools/" in first:
        return "harness"
    top = first.split("/")[0]
    return {"libavcodec": "avcodec", "libavutil": "avutil", "libswresample": "swresample"}.get(top, "other")


# file names: the function's name, made unique
plan = {}
count = collections.Counter(canonical(a)[0] for a in want)
for a in want:
    name, aliases = canonical(a)
    x = next(x for x in funcs[a] if x[0] == name)
    org = origin(x[3])
    stem = name
    if count[name] > 1:
        src = x[3].split(",")[0].split(":")[0] if x[3] != "-" else ""
        tag = re.sub(r"\W", "_", os.path.splitext(os.path.basename(src))[0]) if src else x[2][:6]
        stem = "%s__%s" % (name, tag)
    if stem in KEYWORDS:
        stem += "_fn"
    plan[a] = [org, stem, name, aliases, x[3]]
# functions with the same name and the same code (musl's dummy placeholders): number them in address order
same = collections.defaultdict(list)
for a in sorted(plan):
    same[(plan[a][0], plan[a][1])].append(a)
for group in same.values():
    if len(group) > 1:
        for i, a in enumerate(group, 1):
            plan[a][1] = "%s_%d" % (plan[a][1], i)
plan = {a: tuple(p) for a, p in plan.items()}
assert len({(o, s) for o, s, *_ in plan.values()}) == len(plan), "file names are not unique"

out = os.path.join(lib, "Text")
if os.path.isdir(out):
    shutil.rmtree(out)
HEADER = ("From Stdlib Require Import ZArith Lia.\n"
          "From LinuxProcessSemantics.Riscv Require Import Prelude.\n"
          "From %s.Reusable Require Import YP02.\n"
          "From %s.images Require Plain.\n" % (LIB, STMT))


def piece(a, n, tname):
    return ("Definition %s : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x%x%%Z %d%%nat "
            "TEmpty.\n"
            "Lemma %s_ok : table_ok Plain.M.loaded_segments %s.\nProof.\n"
            "  assert (E : %s = build_table Plain.M.loaded_segments 0x%x%%Z %d%%nat TEmpty) by (vm_compute; "
            "reflexivity).\n  rewrite E. apply build_table_ok0. lia.\nQed.\n" % (tname, a, n, tname, tname, tname, a, n))


entries = []     # (module path, name of its piece) for All.v
ordered = sorted(plan.items(), key=lambda kv: (kv[1][0], kv[1][1]))
if not GROUPS:
    for a, (org, stem, name, aliases, lines) in ordered:
        n = extent(a) // 4
        os.makedirs(os.path.join(out, org), exist_ok=True)
        src = lines if lines != "-" else "no line table"
        also = ("; also named %s" % ", ".join(aliases)) if aliases else ""
        with open(os.path.join(out, org, stem + ".v"), "w") as f:
            f.write("(* SPDX-License-Identifier: MIT *)\n")
            f.write("(** %s: %s, %d instructions at 0x%x%s.\n    Its piece of the code table, written by proof-kit's "
                    "gen_text.py from the binary's symbol fact. *)\n" % (name, src[:160], n, a, also))
            f.write(HEADER)
            f.write(piece(a, n, "t"))
        entries.append(("%s.Text.%s.%s" % (LIB, org, stem), "t"))
else:
    total = sum(extent(a) // 4 for a in plan)
    target = max(1, total // GROUPS)
    by_org = collections.defaultdict(list)
    for a, p in sorted(plan.items()):                 # address order within a folder
        by_org[p[0]].append(a)
    for org, addrs in sorted(by_org.items()):
        bins, cur, size = [], [], 0
        for a in addrs:
            cur.append(a)
            size += extent(a) // 4
            if size >= target:
                bins.append(cur)
                cur, size = [], 0
        if cur:
            bins.append(cur)
        os.makedirs(os.path.join(out, org), exist_ok=True)
        for k, group in enumerate(bins, 1):
            mod = "part%02d" % k
            with open(os.path.join(out, org, mod + ".v"), "w") as f:
                f.write("(* SPDX-License-Identifier: MIT *)\n")
                f.write("(** Pieces of the code table for %d functions, %d instructions; written by proof-kit's "
                        "gen_text.py from the binary's symbol fact.\n" % (len(group), sum(extent(a) // 4 for a in group)))
                for a in group:
                    org_, stem, name, aliases, lines = plan[a]
                    also = (" (also %s)" % ", ".join(aliases)) if aliases else ""
                    f.write("    t_%s: %s%s, %d instructions at 0x%x, %s\n" % (stem, name, also, extent(a) // 4, a,
                            (lines if lines != "-" else "no line table")[:100]))
                f.write("*)\n")
                f.write(HEADER)
                for a in group:
                    f.write(piece(a, extent(a) // 4, "t_" + plan[a][1]))
                    entries.append(("%s.Text.%s.%s" % (LIB, org, mod), "t_" + plan[a][1]))

mods = sorted({m for m, _ in entries})
with open(os.path.join(out, "All.v"), "w") as f:
    f.write("(* SPDX-License-Identifier: MIT *)\n")
    f.write("(** The pieces of the code table, one per function a proof of the program may step through (%d), and their"
            " validity.\n    Written by proof-kit's gen_text.py. *)\n" % len(entries))
    f.write("From Stdlib Require Import List.\nFrom LinuxProcessSemantics.Riscv Require Import Prelude.\n"
            "From %s.Reusable Require Import YP02.\nFrom %s.images Require Plain.\n" % (LIB, STMT))
    for m in mods:
        f.write("Require %s.\n" % m)
    f.write("Import ListNotations.\n")
    f.write("Definition text_parts : list ctable := [\n  %s].\n" % ";\n  ".join("%s.%s" % e for e in entries))
    f.write("Lemma text_parts_ok : Forall (table_ok Plain.M.loaded_segments) text_parts.\nProof.\n"
            "  unfold text_parts.\n")
    for m, t in entries:
        f.write("  apply Forall_cons; [exact %s.%s_ok|].\n" % (m, t))
    f.write("  apply Forall_nil.\nQed.\n")

by_org = collections.Counter(o for o, *_ in plan.values())
print("%s: %d functions, %d instructions; by folder: %s" % (out, len(plan), sum(extent(a) // 4 for a in plan),
      ", ".join("%s %d" % kv for kv in sorted(by_org.items()))))
for a, (org, stem, name, *_ ) in sorted(plan.items()):
    if stem != name:
        print("  %s -> Text/%s/%s.v" % (name, org, stem))
