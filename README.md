# verify-ffmpeg

Rocq proofs about FFmpeg decoder fuzz harnesses, stated over the compiled
RISC-V binaries and the
[Linux process semantics](https://github.com/theorem-labs/rocq-linux-process-semantics)
(LPS) machine model. Each proof targets two properties of one pinned binary:

- `plain_halts`: the harness terminates on every input in scope;
- exact per-call no-leak: each decoder call preserves the multiset of live
  heap blocks.

This repository is a snapshot of two proof roots exported from a private
working tree. It is not synchronised automatically.

## Status

| Decoder | Folder | FFmpeg | Status |
| --- | --- | --- | --- |
| VNULL (null video decoder) | `proofs/ffmpeg-vnull/` | `bcbc18326497` | **Proved** for the pinned binary and scope. `vnull_plain_halts_final` (`theories/Final/Native/VExactFinal.v`) proves `plain_halts` and exact per-call no-leak with no premises. |
| ZERO12V (`012v`) | `proofs/ffmpeg-zero12v-main/` | `9a9f834f0d3c` | **Conditional, not proved.** `zero12v_top` concludes `plain_halts` and exact per-call no-leak, conditional on 43 named certificate verdicts. All 43 certificates are accepted by a native checker (executable evidence, not proof); none has been checked by the Rocq kernel in this root. |

Both use LPS `c0dd863a0f8f` and are scoped to the plain (unsanitised) static
ELF, command-line inputs below 256 MiB, and the harness's own caps. Allowed
assumptions of every audited term: `Classical_Prop.classic`,
`functional_extensionality_dep` and 14 Rocq primitives (each root's
`audits/policy.json`). The exact statements, premises, pins and cautions are in
`proofs/ffmpeg-vnull/status.md` and `proofs/ffmpeg-zero12v-main/README.md`.

Those two documents were written inside the working tree. Paths in them that
start with `../../runs/`, `../../evidence/` or `reports/` point to review
records, receipts and logs that are not part of this repository.

## Layout

| Path | Contents |
| --- | --- |
| `proofs/ffmpeg-vnull/`, `proofs/ffmpeg-zero12v-main/` | The two proof roots: sources, audit gates, `source-manifest.json` (SHA-256 of every input) |
| `proof-kit/` | The shared ProofKit modules these two roots pin |
| `tools/` | The checker and build scripts the roots pin |
| `dependencies/linux-process-semantics/c0dd863a…/` | The LPS model at the pinned commit (MIT, upstream `theories/` projected at this folder) |
| `repos/rocq-linux-process-semantics/lps-c7fbb82e/tools/elf_snapshot.py` | LPS's ELF-to-Rocq generator, used by the image regeneration check (MIT) |
| `harnesses/` | The VNULL harness binary |
| `runs/zero12v-body/…`, `sources/ffmpeg/…` | The ZERO12V harness binary and the inputs of its image regeneration (symbol tables, relocatable twins) |
| `Dockerfile`, `docker-check.sh` | A container with the toolchain, built on the checker image of `theorem-labs/oss-verify-proofs`, and its entry script |

## Verifying with Docker

You need Docker, about 6 GB of disk for the image, and for the full
verification a machine with plenty of memory (tens of GiB) and many hours.

### 1. Build the image

```sh
git clone https://github.com/TrevorHansen/verify-ffmpeg
cd verify-ffmpeg
docker build -t verify-ffmpeg .
```

The image starts from the checker image of
[theorem-labs/oss-verify-proofs](https://github.com/theorem-labs/oss-verify-proofs),
pinned by digest, which already holds OCaml 4.14.3, Rocq 9.2.0, Dune 3.23.0,
stdpp, Flocq and rocq-read-file. Nothing is compiled while the image builds;
the build pulls about 4 GB and copies this repository in.

### 2. Quick check: source integrity (a minute or two)

```sh
docker run --rm verify-ffmpeg
```

For both decoders this checks every proof source, model file, tool and binary
against the SHA-256 hashes in `source-manifest.json`, and rejects `Admitted`,
`admit` and disabled guard checking. For ZERO12V it also regenerates the Rocq
image data from the harness binary and compares it byte for byte.

It passes when both decoders end with

```
PASS: proof-source/resource integrity, pinned model and existing ELF identity
```

This step compiles nothing, so it shows the files are the intended ones, not
that the proofs hold.

### 3. Full verification: compile the proofs and run the audits

One decoder per run:

```sh
docker run --name verify-vnull verify-ffmpeg verify vnull
docker run --name verify-zero12v verify-ffmpeg verify zero12v
```

Each run repeats the quick check, has Rocq compile every module of that
decoder (the kernel checks each proof), and then runs the exact audits. An
audit takes the final theorem, lists every axiom it depends on, and fails if
any is outside the allowed list in `audits/policy.json` (`classic`, functional
extensionality and 14 Rocq primitives).

It passes when the run exits with status 0 and prints one `PASS:` line per
audit: five for VNULL, four for ZERO12V. Any failed module or audit stops the
run with a non-zero status.

A pass for ZERO12V means the conditional theorem is checked: `zero12v_top`
still takes the 43 certificate verdicts as premises (see Status).

Options:

- More parallel jobs (the default is 2; each job can need several GiB):
  `docker run -e JOBS=4 --name verify-vnull verify-ffmpeg verify vnull`
- Resume after an interruption, keeping what is already compiled:
  `docker start -a verify-vnull`
- Remove the container and its build output when done:
  `docker rm verify-vnull`

### What has been run

The full build and audits were run in the working tree before export; they
have not been repeated on this export. In the Docker image the quick check
passes for both decoders, and the full verification was started for each and
compiled without error before being stopped; it has not been run to the end
there.

## Verifying without Docker

Requirements: Rocq 9.2 on OCaml 4.14, Dune >= 3.23, Stdlib, stdpp, Flocq,
Ltac2, rocq-read-file, Python 3, and `llvm-objdump-14` for ZERO12V's image
regeneration check.

Point `toolchain` at the opam switch that holds Rocq (the roots' dependency
policy allows compiler and library files only under that path):

```sh
ln -s "$(opam var prefix)" toolchain
```

Then the same two steps, from the repository root:

```sh
./docker-check.sh                  # quick check, both decoders
./docker-check.sh verify vnull     # full verification
./docker-check.sh verify zero12v
```

## Licences

The proof sources and tools written for this project are under the MIT licence
(`LICENSE`). The LPS model and generator keep their MIT licence (in their
folders). Each proof root's `licenses/` folder holds the licences of the
material it embeds or derives from: FFmpeg (the harness binaries and the image
data transcribed from them are built from FFmpeg at the pinned commits, with
source at https://git.ffmpeg.org/ffmpeg.git) and the upstream proof
contributions.
