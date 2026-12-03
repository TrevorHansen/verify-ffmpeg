# VNULL (FFmpeg null video decoder) proof status

Last updated 2026-11-17. This file is the single current-status record for the
VNULL decoder proof. Update it when a proof's status changes; put narrative and
evidence detail in `reports/summaries/` and link it from here.

## Source code

Paths from the root of the FFmpeg repository:

- Decoder: `libavcodec/null.c` (`ff_vnull_decoder`)
- Fuzzer harness: `tools/target_dec_fuzzer.c`

The paths were checked to exist at FFmpeg commits `bcbc18326497`, `5ab56a36302c`, `9a9f834f0d3c`. This folder's own pinned commit is stated above or in its status text.

## Summary

**The whole-decoder proof is finished for the pinned image and scope.** The
final assembly (`theories/Final/Native/VExactFinal.v`) proves the exact
published `Statements.plain_halts` (`vnull_plain_halts_final`) together with the
exact per-call preservation of the multiset of live `(address, size)` blocks.
All five exact audit modes pass under LPS `c0dd863a` with the original typed
policies and no assumed implementation contracts added.

Scope: the plain release ELF, CLI input files smaller than 256 MiB, the original
five-provider composition and the original 16 GiB source-memory budget. No
sanitizer proof is claimed; sanitizer support images remain in the catalog only.

Re-sealed on 2026-11-17 after an in-place change to two shared build tools
(`tools/proof-kit/native_layout.py` now `a69be84d…`, `native_check.py` now
`eddc07bb…`; dependency-scan rules and `_build*` directory filtering). Only the
two `shared_tools` hashes and nine generated Dune recipe hashes in
`source-manifest.json` changed; no proof source, statement, policy or README
changed and nothing was recompiled (the large certificate modules were not
rechecked). All five exact audits were rerun fresh and pass with the same terms,
assumption reports, typed-gate source and object hashes and dependency closures
as the 2026-11-15 receipts. Evidence:
`evidence/ffmpeg-null-main-bcbc18326497-lps-c0dd863a0f8f/reseal-20261117/`
(`vnull-sealed/`, `vnull-audit-compare.json`).

No VNULL proof jobs were running when this file was written.

The README manifest-unpin pass has renewed all exact audits for the current
manifest without changing proof sources, gate hashes or assumption lists.
Current manifest-bound receipts: `../../runs/dune-build/ffmpeg-vnull/readme-unpin-fix-jr1/readme-unpin-fix-jr1-audits/`
(one `validation.json` per mode). The 2026-11-15 and 2026-11-17 seals below
remain historical evidence for their recorded manifests. README-only edits no
longer require a manifest refresh or exact-audit replay.

## Pins

| Item | Value |
| --- | --- |
| Decoder | `AV_CODEC_ID_VNULL_DEC` (null video decoder; proof namespace `ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer`) |
| FFmpeg commit | `bcbc1832649770fbcedee069bbaae1b5622f9f9a` |
| Plain ELF SHA256 | `8ef90f78398e2b9ef92705bc228584b00d38f856e734a0f71ff53298b2f88dac` |
| LPS model | `c0dd863a0f8f307beca7f2ee5cb4d7686a875779` (c0dd), sources under `dependencies/linux-process-semantics/` |
| Toolchain | Rocq 9.2, Dune 3.23 or later, Stdlib, stdpp, Flocq, Ltac2, rocq-read-file |

Shared ProofKit and LPS-specific backend sources
(`proof-kit/backends/LPS/<pin>/`) are rebuilt against c0dd; VNULL never imports
the installed library's different-model objects.

## Checked

| Area | Result | Audit terms |
| --- | --- | --- |
| Final | Closed halting and exact no-leak gate; 1,470 objects, 3 reports | `VNULL_PLAIN_HALTS`, `VNULL_NO_LEAK_COUNT`, `VNULL_NO_LEAK_EXACT` |
| Providers | 1,247 objects, 6 reports | log-set-level, freep NULL and live, malloc, mallocz, function contracts |
| Runtime core | 932 objects, 2 reports | runtime allocator API and extra |
| Readonly | 737 objects, 3 reports | loader kernel free, readonly check, official obligation |
| Core | 890 objects, 2 reports | loader allocator API and extra |
| Assumptions | Only the original per-mode allowlists | `audits/policy.json` |
| Closure hygiene | No development-tree objects in audited closures | `dependency-policy.json` |
| No-op repeat | 34.89 s (re-seal); source and audit bytes unchanged; two deterministic source exports identical, SHA256 `04421e5b...4aa09c9a` | `evidence/ffmpeg-null-main-bcbc18326497-lps-c0dd863a0f8f/reseal-20261117/vnull-sealed/` (original seal: `vnull-sealed/`) |

The combined result for both null decoders (nine exact modes, 25 fresh reports,
status passed) is
`evidence/ffmpeg-null-main-bcbc18326497-lps-c0dd863a0f8f/result.json`; the
2026-11-17 re-seal with the current tools is
`evidence/ffmpeg-null-main-bcbc18326497-lps-c0dd863a0f8f/reseal-20261117/result.json`.

## Cautions

- The 256 MiB input limit needed new resource accounting
  (`Exp.SmallMapBudget`, `ProofKit.Allocator.Placement512`); both depend on
  explicit invariants discharged by the final composition. VNULL selects a local
  `ProofKit.Reusable.YM01` override (`theories/Runtime/SharedOverrides/YM01.v`)
  for the larger placement bound; the canonical shared c7 source is unchanged.
- VNULL has not had ANULL's interface/implementation refactor. Several
  composition and site modules still import modules containing concrete proofs,
  and the optional boundary-check configuration is empty. No abstract-boundary
  closure check is claimed (`BOUNDARIES.md`).
- The contract vocabulary keeps nominal dependencies on the native image and
  runtime types. Source reuse does not transfer a theorem to a different binary
  without its own checked bindings.
- Several large data modules recompute certificates from source, so a clean
  replay is expensive. A source-only `check.py` run and the source exports are
  integrity checks, not fresh kernel replays.
- Changing the model, binary or a constant requires updated manifests and a
  successful replay.
- The proof does not cover other FFmpeg builds, inputs of 256 MiB or more, or
  sanitizer builds.

## Layout and commands

Source ownership is `module-map.json` and `source-manifest.json`; `LAYOUT.md`
describes `theories/{Image,Contracts,Functions,Runtime,Harness,Final}`, the five
exact typed gates in `audits/`, and the Dune recipes in `assembly/`.
`project.json` (schema4) selects the binary, LPS tree, ProofKit root and shared
tools; `check.py` only loads the engine in `tools/proof-kit/`.

```sh
export PATH=<opam switch>/bin:$PATH  # local toolchain
python3 check.py                  # source, resource, model and ELF integrity
python3 check.py --verify -j 2    # full build, metadata, five exact audits
python3 check.py --describe       # dependency discovery
python3 check.py --export /tmp/vnull-sources.tar
```

Generated objects live under `_build/`; current receipts are linked above.

## Executable evidence

An instrumented RISC-V companion built from the pinned FFmpeg release ran a
ten-minute campaign at a 16 MiB input limit: 6,814 executions, 786 evaluated
clause rows, no contract violation or crash
(`evidence/null-contract-fuzz-20261115/REPORT.md`). The companion is not the
proof ELF, and unevaluated clause rows are uncovered. This is test evidence, not
proof.

## Where the detail is

| Topic | Location |
| --- | --- |
| Rebuild, LPS port and replay history | `reports/summaries/null_ffmpeg_main_bcbc18326497.md` |
| Earlier c7 checkpoint (historical) | `reports/summaries/vnull_lps_c7_migration.md` |
| Indexed contracts | `proof-index/functions/VNULL.*.tsv` (`c7_native_endpoints` describes the earlier model) |
| Frozen final evidence | `evidence/ffmpeg-null-main-bcbc18326497-lps-c0dd863a0f8f/reseal-20261117/vnull-sealed/` (historical manifest; same shared tools); `vnull-sealed/` (original 2026-11-15 seal) |
| Historical migration material | `in-progress-proofs/archive/ffmpeg-vnull-migration-20261115/`, `archive/ffmpeg-null/` |
