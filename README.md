# verify-ffmpeg

[Rocq](https://rocq-prover.org/) proofs about [FFmpeg](https://ffmpeg.org/) decoder fuzz harnesses, stated over the compiled
RISC-V binaries and the
[Linux process semantics](https://github.com/theorem-labs/rocq-linux-process-semantics)
(LPS) machine model. Each proof targets two properties of one pinned binary:

- `plain_halts`: the harness terminates on every input in scope;
- exact per-call no-leak: each decoder call preserves the multiset of live
  heap blocks.

This repository is a snapshot of proof roots exported from a private
working tree. It is not synchronised automatically. See the
[Verify-FFmpeg project overview](https://minkeyrink.com/verify_ffmpeg.html) for background.

## Status

| Decoder | Folder | FFmpeg | Status |
| --- | --- | --- | --- |
| VNULL (null video decoder) | `proofs/ffmpeg-vnull/` | `bcbc18326497` | **Proved** for the pinned binary and scope. `vnull_plain_halts_final` (`theories/Final/Native/VExactFinal.v`) proves `plain_halts` and exact per-call no-leak with no premises. |
| ZERO12V (`012v`) | `proofs/ffmpeg-zero12v-main/` | `9a9f834f0d3c` | **Full verification pending.** The public audit requires `ZERO12V_FULL`. It checks all 43 certificate verdicts for the shipped image and applies them to `zero12v_top` to obtain termination and exact per-call no-leak. |

The listed proofs use LPS `c0dd863a0f8f` and are scoped to the plain (unsanitised) static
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
| `proofs/ffmpeg-vnull/`, `proofs/ffmpeg-zero12v-main/` | Proof roots: sources, audit gates, `source-manifest.json` (SHA-256 of every input) |
| `proof-kit/` | The shared ProofKit modules these roots pin |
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

### 2. Verify the shipped binaries

```sh
docker run --rm verify-ffmpeg
```

Exit status 0 requires both binaries to pass. For each decoder, Rocq must check
termination and exact per-call preservation of live heap blocks with no pending
certificate premises. The exact audits check the assumptions of those terms
against the root's allowed list. An export that supplies only a conditional
theorem fails full verification.

To select one decoder:

```sh
docker run --name verify-vnull verify-ffmpeg verify vnull
docker run --name verify-zero12v verify-ffmpeg verify zero12v
```

The default is one build job. Restart an interrupted container with
`docker start -a verify-vnull` or `docker start -a verify-zero12v`.

### Optional source and binary integrity check

```sh
docker run --rm verify-ffmpeg source
```

This checks the pinned sources, tools, model and ELF hashes and regenerates
ZERO12V's image data. It does not compile the proofs.

### What has been run

A clean checkout of the earlier export at `d778d525` passed all five VNULL
audits and all four conditional ZERO12V audits outside Docker. The current
ZERO12V verification adds a premise-free endpoint. Its first complete Docker
run is pending.
