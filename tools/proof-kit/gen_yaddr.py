"""Write a harness's address sheet (Reusable/YAddr.v) for its binary, from a reference sheet written for another
binary of the same runtime.

The reference sheet names facts about its binary (a symbol and an offset in it, a symbol's end, an instruction offset
in a function, a call site's jal encoding, a string, a GOT slot, a section or segment bound, a length); this tool reads
each entry with its tag, works out what it names in the reference binary, and finds the same thing in the target:

  by sym / by symbol / by ref   the containing symbol plus an offset (an offset in a function is mapped as below)
  by end                        the symbol's end (address + size)
  by off                        an instruction offset in a function, mapped instruction by instruction: a jal or j to
                                another function may be an auipc+jalr/jr pair in the other binary (call relaxation), so
                                the sequences are aligned with that allowed and every relaxed site is reported
  jal at                        the jal instruction word (IX) and its 21-bit immediate (JX), read again from the target
  by str                        the bytes stored there (up to the NUL), found in the target's .rodata
  by got                        the GOT slot holding the same symbol
  by sec_lo / sec_hi / text_*   a section's bounds;  by page / by len: the page-aligned LOAD segments
  .text size / 4                the instruction count of .text
  LX_tabs*                      the span from debruijn32 to the end of small_cnt_tab, plus its offset

Entries it cannot map exactly are reported and written as a comment, never guessed.  The harness's own footprint
(HX_hw, HX_hr) comes from --footprint (a file of `HX_name := [(lo, hi); ...]` lines), or is written empty.

usage: python3 -I gen_yaddr.py <ref YAddr.v> <ref twin> <ref symbols.tsv> <target twin> <target symbols.tsv>
                               <target harness> <out YAddr.v> [--footprint FILE]
"""
import bisect
import collections
import re
import struct
import subprocess
import sys

args = sys.argv[1:]
footprint = None
if "--footprint" in args:
    i = args.index("--footprint")
    footprint = args[i + 1]
    del args[i:i + 2]
ref_sheet, ref_bin, ref_tsv, tgt_bin, tgt_tsv, tgt_harness, out_path = args

ENTRY = re.compile(r"^Notation (\w+) := (.+?) \(only parsing\)\.\s*\(\* (.*?) \*\)\s*$")


class Bin:
    def __init__(self, path, tsv):
        self.path = path
        self.funcs, self.objs, self.secs = {}, [], {}
        for line in open(tsv):
            if line.startswith("#"):
                continue
            p = line.rstrip("\n").split("\t")
            name, kind, addr, size = p[0], p[1], int(p[2], 16), int(p[3])
            if kind == "func":
                self.funcs.setdefault(name, (addr, size))
            elif kind == "object":
                self.objs.append((addr, size, name))
            elif kind == "section":
                self.secs[name] = (addr, size)
        self.objs.sort()
        self.by_addr = sorted((a, s, n) for n, (a, s) in self.funcs.items())
        raw = open(path, "rb").read()
        self.raw = raw
        phoff, = struct.unpack_from("<Q", raw, 0x20)
        shoff, = struct.unpack_from("<Q", raw, 0x28)
        phentsize, phnum, shentsize, shnum, shstrndx = struct.unpack_from("<HHHHH", raw, 0x36)
        self.loads = []
        for i in range(phnum):
            t, flags, off, vaddr, paddr, filesz, memsz, align = struct.unpack_from("<IIQQQQQQ", raw, phoff + i * phentsize)
            if t == 1:
                self.loads.append((vaddr, memsz, flags))
        sh = [struct.unpack_from("<IIQQQQIIQQ", raw, shoff + i * shentsize) for i in range(shnum)]
        st = sh[shstrndx]
        self.data = []
        for x in sh:
            nm = raw[st[4] + x[0]:raw.index(b"\0", st[4] + x[0])].decode()
            if x[2] & 2 and x[1] != 8 and x[3]:
                self.data.append((x[3], x[3] + x[5], nm, x[4]))

    def bytes_at(self, a, n):
        for lo, hi, nm, off in self.data:
            if lo <= a < hi:
                return self.raw[off + a - lo:off + min(a - lo + n, hi - lo)]
        return None

    def section(self, name):
        for lo, hi, nm, off in self.data:
            if nm == name:
                return lo, hi, off
        raise KeyError(name)

    def containing(self, a, prefer):
        """Symbols holding address a, functions first, the one whose name `prefer` mentions first."""
        cands = []
        for n, (fa, fs) in self.funcs.items():
            if fa <= a < fa + max(fs, 1):
                cands.append(("func", n, fa, fs))
        for oa, os_, n in self.objs:
            if oa <= a < oa + max(os_, 1):
                cands.append(("object", n, oa, os_))
        cands.sort(key=lambda c: (c[1].strip("_") not in prefer, c[0] != "func", -len(c[1])))
        return cands

    def insns(self, name):
        a, s = self.funcs[name]
        out = subprocess.run(["llvm-objdump-14", "-d", "--no-show-raw-insn", "--start-address=%d" % a,
                              "--stop-address=%d" % (a + s), self.path], capture_output=True, text=True).stdout
        res = []
        for line in out.splitlines():
            m = re.match(r"^\s*([0-9a-f]+):\s+(\S+)\s*([^<]*)", line)
            if m:
                res.append((int(m.group(1), 16) - a, m.group(2), m.group(3).strip()))
        return res


R, T = Bin(ref_bin, ref_tsv), Bin(tgt_bin, tgt_tsv)
problems, notes = [], []
_maps = {}


def offset_map(fn):
    """{ref offset: (target offset, relaxed)} for each instruction of fn."""
    if fn in _maps:
        return _maps[fn]
    a, b = R.insns(fn), T.insns(fn)
    m, i, j = {}, 0, 0
    while i < len(a) and j < len(b):
        (oa, pa, xa), (ob, pb, xb) = a[i], b[j]
        if pa == pb:
            m[oa] = (ob, False)
            i += 1
            j += 1
        elif pa in ("jal", "j") and pb == "auipc" and j + 1 < len(b) and b[j + 1][1] in ("jalr", "jr"):
            m[oa] = (ob, True)
            i += 1
            j += 2
        elif pb in ("jal", "j") and pa == "auipc" and i + 1 < len(a) and a[i + 1][1] in ("jalr", "jr"):
            m[oa] = (ob, True)
            m[a[i + 1][0]] = (ob, True)
            i += 2
            j += 1
        else:
            raise ValueError("%s: the instruction sequences part at ref +0x%x (%s %s) / target +0x%x (%s %s)"
                             % (fn, oa, pa, xa, ob, pb, xb))
    if i < len(a) or j < len(b):
        raise ValueError("%s: the instruction sequences have different lengths after alignment" % fn)
    m[R.funcs[fn][1]] = (T.funcs[fn][1], False)       # the end
    _maps[fn] = m
    return m


def map_func_offset(fn, off, entry):
    if fn not in T.funcs:
        raise ValueError("%s: no function %s in the target" % (entry, fn))
    if R.funcs[fn][1] == T.funcs[fn][1] or off == 0:
        return off
    if off == R.funcs[fn][1]:
        return T.funcs[fn][1]
    m = offset_map(fn)
    if off not in m:
        raise ValueError("%s: +0x%x is not an instruction boundary of %s" % (entry, off, fn))
    new, relaxed = m[off]
    if relaxed:
        notes.append("%s: %s+0x%x is a relaxed call site (jal <-> auipc+jalr): its proof steps change" % (entry, fn, off))
    return new


def fmt_like(template, v):
    """Write value v in the form the reference entry used."""
    if "%bv : word" in template:
        return "(0x%x%%bv : word)" % v
    if template.startswith("0x") or template.startswith("("):
        return "0x%x" % v
    return "%d" % v


def by_content(name, v):
    a = by_code(name, v)
    if a is not None:
        return a
    return by_content_only(name, v)


def by_content_only(name, v):
    """The target address holding the same bytes as the reference object around v (a constant table the linker may
    have merged with an identical one, so which symbol holds it is an accident of layout)."""
    cands = [c for c in R.containing(v, "") if c[0] == "object"]
    if not cands:
        raise ValueError("%s: no object holds 0x%x in the reference" % (name, v))
    kind, sym, sa, ss = cands[0]
    pat = R.bytes_at(sa, ss)
    lo, hi, off = T.section(".rodata")
    ro = T.raw[off:off + hi - lo]
    k = ro.find(pat)
    while k >= 0 and (lo + k) % 8 != sa % 8:
        k = ro.find(pat, k + 1)
    if k < 0:
        raise ValueError("%s: the %d bytes of %s are not in the target's .rodata" % (name, ss, sym))
    return lo + k + (v - sa)


def by_symbol(name, v, tag=""):
    if tag == "by ref":
        return by_content(name, v)
    key = re.sub(r"^[A-Z]X_", "", name)
    cands = R.containing(v, key)
    if not cands:
        raise ValueError("%s: no symbol holds 0x%x in the reference" % (name, v))
    kind, sym, sa, ss = cands[0]
    off = v - sa
    if kind == "func":
        off = map_func_offset(sym, off, name)
        if sym not in T.funcs:
            raise ValueError("%s: no function %s in the target" % (name, sym))
        return T.funcs[sym][0] + off
    tg = [o for o in T.objs if o[2] == sym and o[1] == ss]
    if len(tg) != 1:
        raise ValueError("%s: the object %s (%d B) is in the target %d times" % (name, sym, ss, len(tg)))
    return tg[0][0] + off


def by_end(name, v):
    key = re.sub(r"^[A-Z]X_|_end$", "", name)
    for fn, (fa, fs) in sorted(R.funcs.items(), key=lambda kv: kv[0].strip("_") not in key):
        if fa + fs == v and fs > 0:
            if fn not in T.funcs:
                raise ValueError("%s: no function %s in the target" % (name, fn))
            return T.funcs[fn][0] + T.funcs[fn][1]
    for oa, os_, on in R.objs:
        if oa + os_ == v:
            tg = [o for o in T.objs if o[2] == on and o[1] == os_]
            if len(tg) == 1:
                return tg[0][0] + tg[0][1]
    raise ValueError("%s: no symbol ends at 0x%x in the reference" % (name, v))


def by_off(name, v):
    # Names retain the original template's offset across repeated retargets.
    # The notation's value is the offset in this reference binary.
    match = re.fullmatch(r"(.+)_([0-9a-f]+)", name[3:])
    if not match:
        raise ValueError("%s: its name does not end in a hexadecimal offset" % name)
    fn = match.group(1)
    if fn not in R.funcs:
        for c in ("_" + fn, "__" + fn):
            if c in R.funcs:
                fn = c
                break
    if fn not in R.funcs:
        raise ValueError("%s: no function %s in the reference" % (name, fn))
    return map_func_offset(fn, v, name)


_refs = {}


def code_refs(B, fns):
    """{address: [(function, offset of the auipc)]}: the addresses the given functions' code builds with auipc and
    the next instruction that uses the same register (addi, or a load or store offset)."""
    out = collections.defaultdict(list)
    for fn in fns:
        if fn not in B.funcs:
            continue
        ins = B.insns(fn)
        for k, (off, op, args) in enumerate(ins):
            if op != "auipc":
                continue
            rd, imm = [a.strip() for a in args.split(",")]
            imm = int(imm, 0)
            imm -= (1 << 20) if imm >= 1 << 19 else 0
            base = B.funcs[fn][0] + off + (imm << 12)
            for off2, op2, args2 in ins[k + 1:k + 4]:
                a2 = [a.strip() for a in args2.split(",")]
                m = re.fullmatch(r"(-?\d+)\((\w+)\)", a2[-1]) if a2 else None
                if op2 in ("addi", "addiw") and len(a2) == 3 and a2[1] == rd:
                    out[base + int(a2[2], 0)].append((fn, off))
                    break
                if m and m.group(2) == rd:
                    out[base + int(m.group(1))].append((fn, off))
                    break
    return out


def by_code(name, v):
    """The address the target's code builds where the reference's code builds v: the same instruction pair of the same
    function (its offset mapped as for `by off`).  None if no code of the sheet's functions addresses v."""
    if "R" not in _refs:
        _refs["R"] = code_refs(R, SHEET_FUNCS)
    hits = _refs["R"].get(v)
    if not hits:
        return None
    fn, off = hits[0]
    o = map_func_offset(fn, off, name)
    if "T" not in _refs:
        _refs["T"] = code_refs(T, SHEET_FUNCS)
    want = T.funcs[fn][0] + o
    for addr, sites in _refs["T"].items():
        if (fn, o) in sites:
            return addr
    raise ValueError("%s: %s+0x%x builds 0x%x in the reference, but no address at the mapped site in the target"
                     % (name, fn, off, v))


def by_str(name, v):
    a = by_code(name, v)
    if a is not None:
        return a
    b = R.bytes_at(v, 64)
    n = b.find(b"\0")
    pat = b[:n + 1] if n >= 0 else b
    lo, hi, off = T.section(".rodata")
    ro = T.raw[off:off + hi - lo]
    rlo = R.section(".rodata")[0]
    for p in (pat, pat[:16], pat[:8]):
        ks = []
        k = ro.find(p)
        while k >= 0:
            # a string has no alignment; a constant matched on its first 8 or 16 bytes keeps the reference's
            if p is pat or (lo + k) % 8 == v % 8:
                ks.append(k)
            k = ro.find(p, k + 1)
        # among the places holding these bytes, prefer the one at the reference's offset in .rodata (the same place
        # when the layout is the same), then the first
        k = (v - rlo) if (v - rlo) in ks else (ks[0] if ks else -1)
        if k >= 0:
            if p is not pat:
                notes.append("%s: matched on its first %d bytes only" % (name, len(p)))
            return lo + k
    raise ValueError("%s: the bytes %r are not in the target's .rodata" % (name, pat[:24]))


def got_target(B, slot):
    w, = struct.unpack("<Q", B.bytes_at(slot, 8))
    c = B.containing(w, "")
    return (c[0][1], w - c[0][2]) if c else ("#", w)


def by_got(name, v):
    want = got_target(R, v)
    lo, hi, off = T.section(".got")
    hits = [a for a in range(lo, hi, 8) if got_target(T, a) == want]
    if len(hits) != 1:
        raise ValueError("%s: %d GOT slots of the target hold %s+%d" % (name, len(hits), want[0], want[1]))
    return hits[0]


SECNAME = {"rodata": ".rodata", "data": ".data", "bss": ".bss", "eh_frame_hdr": ".eh_frame_hdr",
           "eh_frame": ".eh_frame", "fini_array": ".fini_array", "init_array": ".init_array", "got": ".got",
           "data_rel_ro": ".data.rel.ro"}


def by_sec(name, v, hi):
    sec = SECNAME[re.sub(r"^AX_sec_|_(lo|hi)$", "", name)]
    a, s = T.secs[sec]
    return a + s if hi else a


def pages(B):
    segs = sorted(B.loads)
    if len(segs) != 4:
        raise ValueError("%s: expected 4 LOAD segments, found %d" % (B.path, len(segs)))
    starts = [a - a % 4096 for a, s, f in segs]
    end = segs[-1][0] + segs[-1][1]
    end = (end + 4095) // 4096 * 4096
    return dict(ro=starts[0], text=starts[1], relro=starts[2], data=starts[3], end=end)


SHEET_FUNCS = set()
for _l in open(ref_sheet):
    _m = re.match(r"^Notation [A-Z]X_(\w+?)(?:_[0-9a-f]+)?(?:_end)? :=", _l)
    if _m:
        for _c in (_m.group(1), "_" + _m.group(1), "__" + _m.group(1)):
            if _c in R.funcs:
                SHEET_FUNCS.add(_c)
rows, done, ref_vals = [], {}, {}
for line in open(ref_sheet):
    m0 = ENTRY.match(line.rstrip("\n"))
    if m0:
        ref_vals[m0.group(1)] = m0.group(2)
def derived(name, val):
    """(base entry, offset) when the entry is named <base>_<hex> and its reference value is the base's plus that
    offset (a string's tail, a field of an object): it is then the base's target value plus the same offset."""
    m = re.match(r"^(\w+)_([0-9a-f]+)$", name)
    if not m or m.group(1) not in ref_vals:
        return None
    a = re.search(r"0x[0-9a-f]+", val)
    b = re.search(r"0x[0-9a-f]+", ref_vals[m.group(1)])
    if a and b and int(a.group(0), 16) - int(b.group(0), 16) == int(m.group(2), 16):
        # an offset into a function is not "base + hex" in another binary (call relaxation moves instructions):
        # those go through the instruction alignment like any other offset in code
        if any(c[0] == "func" for c in R.containing(int(b.group(0), 16), "")):
            return None
        return m.group(1), int(m.group(2), 16)
    return None


deferred = []
for line in open(ref_sheet):
    m = ENTRY.match(line.rstrip("\n"))
    if not m:
        continue
    name, val, tag = m.groups()
    if not name.startswith(("OX_", "IX_", "JX_", "NX_", "LX_", "HX_")) and derived(name, val):
        deferred.append((name, val, tag))
        rows.append((name, None, "DEFERRED"))
        continue
    try:
        num = re.search(r"0x[0-9a-f]+|\d+", val)
        v = int(num.group(0), 0) if num else None
        if name.startswith("HX_"):
            rows.append((name, None, tag))
            continue
        if tag in ("by sym", "by symbol", "by ref"):
            new = fmt_like(val, by_symbol(name, v, tag))
        elif tag == "by end":
            new = fmt_like(val, by_end(name, v))
        elif tag == "by off":
            new = fmt_like(val, by_off(name, v))
        elif tag.startswith("jal at"):
            # The comment records the actual reference call site. The name
            # may still encode an offset from an earlier template binary.
            reference_pc = int(tag.removeprefix("jal at "), 0)
            candidates = [c for c in R.containing(reference_pc, name) if c[0] == "func"]
            if not candidates:
                raise ValueError("%s: no function holds its reference jal site" % name)
            _, fn, reference_base, _ = candidates[0]
            o = map_func_offset(fn, reference_pc - reference_base, name)
            pc = T.funcs[fn][0] + o
            word, = struct.unpack("<I", T.bytes_at(pc, 4))
            if word & 0x7f != 0x6f:
                raise ValueError("%s: the target's instruction at 0x%x is not a jal (word 0x%08x)" % (name, pc, word))
            if name.startswith("IX_"):
                new = "(0x%08x%%bv : bv 32)" % word
            else:
                imm = (((word >> 31) & 1) << 20) | (((word >> 12) & 0xff) << 12) | (((word >> 20) & 1) << 11) \
                    | (((word >> 21) & 0x3ff) << 1)
                new = "(%d%%bv : bv 21)" % imm
            tag = "jal at 0x%x" % pc
        elif tag == "by str":
            new = fmt_like(val, by_str(name, v))
        elif tag == "by got":
            new = fmt_like(val, by_got(name, v))
        elif tag in ("by sec_lo", "by sec_hi"):
            new = fmt_like(val, by_sec(name, v, tag == "by sec_hi"))
        elif tag == "by text_start":
            new = fmt_like(val, T.secs[".text"][0])
        elif tag == "by text_end":
            new = fmt_like(val, T.secs[".text"][0] + T.secs[".text"][1])
        elif tag == "by page":
            new = fmt_like(val, pages(T)[name.split("_page_")[1]])
        elif tag == "by len":
            p = pages(T)
            seg = name[3:]
            nxt = {"ro": "text", "text": "relro", "relro": "data", "data": "end"}[seg]
            new = fmt_like(val, p[nxt] - p[seg])
        elif tag.startswith(".text size"):
            new = "%d%%nat" % (T.secs[".text"][1] // 4)
        elif tag.startswith("debruijn32 .. end of small_cnt_tab"):
            # from where AX_debruijn32 was found (by content) to the end of small_cnt_tab
            rd = int(re.search(r"0x[0-9a-f]+", ref_vals["AX_debruijn32"]).group(0), 16)
            td = int(re.search(r"0x[0-9a-f]+", done["AX_debruijn32"]).group(0), 16)
            rs = [o for o in R.objs if o[2] == "small_cnt_tab"][0]
            ts = [o for o in T.objs if o[2] == "small_cnt_tab"][0]
            base_ref = rs[0] + rs[1] - rd
            span = ts[0] + ts[1] - td
            if span != base_ref:
                notes.append("%s: the span debruijn32 .. small_cnt_tab is 0x%x here, 0x%x in the reference: the "
                             "rodata between them differs" % (name, span, base_ref))
            new = fmt_like(val, span + (v - base_ref))
        else:
            raise ValueError("%s: unknown tag %r" % (name, tag))
        rows.append((name, new, tag))
        done[name] = new
    except (ValueError, KeyError, StopIteration) as e:
        problems.append(str(e))
        rows.append((name, None, "UNMAPPED: %s" % e))

for name, val, tag in deferred:
    base, off = derived(name, val)
    i = next(k for k, r in enumerate(rows) if r[0] == name)
    if done.get(base) is None:
        problems.append("%s: its base %s is unmapped" % (name, base))
        rows[i] = (name, None, "UNMAPPED: its base %s is unmapped" % base)
        continue
    b = int(re.search(r"0x[0-9a-f]+", done[base]).group(0), 16)
    new = fmt_like(val, b + off)
    rows[i] = (name, new, "%s (%s + 0x%x)" % (tag, base, off))
    done[name] = new

fp = {}
if footprint:
    for line in open(footprint):
        m = re.match(r"^\s*(HX_\w+)\s*:=\s*(\[.*\])\s*$", line)
        if m:
            fp[m.group(1)] = m.group(2)

with open(out_path, "w") as f:
    f.write("(* SPDX-License-Identifier: MIT *)\n")
    f.write("(** The addresses and numbers this proof library reads from the plain binary of\n    %s, each named for "
            "what it is: a symbol\n    and an offset in it, a segment bound or length, a string, a call site.  The\n"
            "    library's files use these names in place of the numbers, and every value is\n    checked against "
            "the binary's image where the library uses it.  Written by\n    proof-kit's gen_yaddr.py from the "
            "binary's symbol fact. *)\n" % tgt_harness)
    f.write("From Stdlib Require Import ZArith List.\nFrom LinuxProcessSemantics.LinuxProcessSem Require Import "
            "BvBase RiscvSemantics.\nImport ListNotations.\nOpen Scope Z_scope.\n"
            "#[local] Set Warnings \"-notation-for-abbreviation\".\n")
    for name, new, tag in rows:
        if name.startswith("HX_"):
            f.write("Notation %s := %s (only parsing).  (* the harness's footprint *)\n" % (name, fp.get(name, "[]")))
        elif new is None:
            f.write("(* %s: %s *)\n" % (name, tag))
        else:
            f.write("Notation %s := %s (only parsing).  (* %s *)\n" % (name, new, tag))

print("%s: %d entries, %d unmapped, %d notes" % (out_path, len(rows), len(problems), len(notes)))
for p in problems:
    print("UNMAPPED", p)
for n in notes:
    print("NOTE", n)
