# VNULL maintained layout

The working source root is `in-progress-proofs/ffmpeg-vnull/`.

| Directory | Owner |
| --- | --- |
| `theories/Image/` | Image resources, addresses, shapes, scope and native image bindings |
| `theories/Contracts/` | Existing contract vocabulary, ownership and native propositions |
| `theories/Functions/` | Concrete function and call-site proofs |
| `theories/Runtime/` | Concrete allocator, startup, segment and support proofs |
| `theories/Harness/` | Driver execution, certificate computations and composition |
| `theories/Final/` | Closed native composition and whole-program results |
| `audits/` | Five original exact typed gate sources and assumption policies |
| `assembly/` | Dune recipes only; logical sources/objects are generated under `_build/` |
| `licenses/` | Preserved upstream license notices |

`module-map.json` maps each maintained or explicitly shared source to one
logical target. Physical moves do not create forwarding modules, new nominal
contract types or old-path aliases. `source-manifest.json` records source,
resource, model, build-tool and binary identities. `project.json` selects the
shared source and tool roots separately and contains the build configuration directly (schema4).

The current package contains the union of sources needed by all five checked
audits, plus the complete pinned LPS inventory and original image resources.
The original `Driver.v` scope source remains pinned as a non-built input.
Native sources were promoted byte-for-byte from the checked completed build;
the original generator inputs and patches remain historical provenance only.
No maintained source is read from the archived migration directory.

Common proof code belongs in ProofKit; reusable build and audit code belongs in
workspace `tools/`. This conversion selects byte-identical canonical
sources where available and explicit model-specific sources where necessary. Image-specific
runtime code still lives here even when its historical basename is `Reusable`.
A generic-sounding name alone is not evidence of image independence.

The relocated migration archive preserves original evidence bytes, including
snapshots whose records mention their former location. Its before/after maps
explain those paths. It is not a second maintained source tree.
