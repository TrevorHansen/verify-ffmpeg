# VNULL: halting and exact per-call no-leak

The maintained proof is `in-progress-proofs/ffmpeg-vnull/`.
`open-source-proof` is publication output only.

The final assembly is [VExactFinal.v](theories/Final/Native/VExactFinal.v).
This maintained reproof targets the official `Statements.plain_halts` and exact
per-call preservation of the multiset of live `(address, size)` blocks for
FFmpeg `bcbc1832649770fbcedee069bbaae1b5622f9f9a`. The selected LPS revision is
`c0dd863a0f8f307beca7f2ee5cb4d7686a875779`. The selected plain binary accepts files smaller than **256 MiB**;
the original five-provider composition, 16 GiB source-memory budget and exact
audit gates are retained. Historical sanitizer support images remain in the
catalog; no sanitizer proof is claimed.

## Build

Activate the native Rocq 9.2 toolchain with Dune >=3.23, Stdlib, stdpp, Flocq,
Ltac2 and rocq-read-file, then run from this directory:

```sh
python3 check.py
python3 check.py --verify -j 2
```

The first command checks source/resource/model/binary integrity. `--verify`
settles full proof compilation before extracting metadata and running all five
exact audits: core, readonly, runtime-core, providers and final. `--build`
compiles all final and typed-gate targets without assumption queries;
`--metadata` also extracts declarations; `--describe` checks dependency discovery.
All generated files and current build/audit results stay in `_build/`.

The local `check.py` only loads the shared engine from `tools/proof-kit/`. There is no
local tools or configuration directory. `project.json` selects the binary,
LPS tree, ProofKit source root, shared tool root, logical build settings and audit/boundary configuration (schema4).

The ELF SHA256 is
`8ef90f78398e2b9ef92705bc228584b00d38f856e734a0f71ff53298b2f88dac`.
The LPS pin is `c0dd863a0f8f307beca7f2ee5cb4d7686a875779`.
Its sources live in the shared workspace dependency tree. Exact matching shared
proofs come from ProofKit's canonical sources; model-specific source exports are
explicitly selected under `proof-kit/backends/LPS/<pin>/`. This project rebuilds
them against the selected LPS revision and never imports the installed library's different-model objects.
Changing these selections requires regenerating image/model bindings as needed,
updating the reviewed manifests and rerunning the proof; a path edit alone does
not establish compatibility.

## Source ownership and evidence

See [LAYOUT.md](LAYOUT.md) and [BOUNDARIES.md](BOUNDARIES.md). This maintained source contains the new-image and newer-model reproof in progress. The frozen baseline exports preserve the previous proof inputs.
Normal builds consume the selected sources and do not rerun retargeting scripts. Five large
data modules still compute their certificates from source; a clean replay can
be expensive. Source integrity alone is not fresh kernel checking.

Historical migration work, logs, old build caches and sealed snapshots are
preserved separately in `in-progress-proofs/archive/ffmpeg-vnull-migration-20261115/`.
No compatibility links were added. Older recorded absolute paths remain
historical evidence; the relocation records map them to their preserved storage.
The old-model `in-progress-proofs/archive/ffmpeg-null/vnull*` inputs remain separate for historical checks.

The original completed proof and the first root relocation passed all five
audits for their original ELF. Those historical checks do not certify this
new binary. The current full replay and exact audits remain pending.

To export a deterministic source-only publication bundle:

```sh
python3 check.py --export /tmp/vnull-sources.tar
```

The bundle includes selected ProofKit/LPS sources, licenses and the pinned ELF;
it excludes historical evidence and local compiled objects. The exporter itself
checks source integrity, not the final proof.
