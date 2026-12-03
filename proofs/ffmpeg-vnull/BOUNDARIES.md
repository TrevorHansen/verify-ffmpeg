# VNULL interface and implementation preference

Prefer contract boundaries in caller and composition proofs. Concrete final
assembly must supply checked implementations for every implementation obligation.
This is a preference, not a universal prohibition, and the existing contract
types and theorem premises are retained.

`Contracts/Language` owns `FnBase`, `FnForm`, `FnForm2`, `FnForm3` and `CLang`.
`Contracts/NativeBindings` owns the existing named, allocation and cut propositions.
Function implementations live under `Functions/Native`; native provider and final
assembly lives under `Final/Native`; driver composition is under `Harness`.

This layout conversion preserves proof bodies. It does not claim the same new
interface cuts as ANULL's later refactor. The contract vocabulary still has
nominal image/runtime dependencies, and several composition/site modules retain
imports of modules containing concrete proofs. Separating their definitions
further needs an explicit interface change and consumer replay; merely moving
files must not suggest their transitive closures are implementation-free.

The shared allocator/model and memory source exports are compiled against the
same selected model as VNULL. Binary addresses, native image classes and final theorem
assembly stay decoder-specific. Source reuse does not transfer a theorem to a
different binary without its own checked bindings.

The five audit gate sources are copied exactly from the completed VNULL migration.
The source manifest binds their types and the allowed assumptions remain the
original per-mode sets. `check.py --verify` compiles every typed gate before
running shared exact assumption audits. No new abstract-boundary closure check
is claimed; the optional boundary-check configuration is empty for now.


## Dependency boundaries

`dependency-policy.json` declares allowed project roots and explicit external
model, binary and toolchain inputs. Run the shared fast check with:

```sh
python3 ../../tools/proof-kit/dependency_boundaries.py --root .
```

The normal `python3 check.py` also runs this lint. It checks declared source
inputs, qualified proof imports and literal paths in build recipes, resolving
symlinks before deciding ownership. Only this decoder and ProofKit are allowed
as project dependencies; the pinned LPS model, exact binary file and configured
toolchain are explicit external inputs. Documentation and historical provenance
are not build dependencies.

`python3 check.py --verify` additionally enforces the same policy on every
object, source, direct dependency and resource in each independently discovered
transitive audit closure. A compiler load path cannot grant extra permission.
The policy and checker are hashed audit inputs. The lint is not an operating
system sandbox for arbitrary Python or shell I/O.

## New-image resource accounting

The 256 MiB driver needs a bound that counts large live user mappings
separately from small cached allocator mappings. `Exp.SmallMapBudget` provides
the invariant, preservation proofs and resource bound. The existing nominal
allocator-model types are reused; the checked implementation is required by the
final composition. `ProofKit.Allocator.Placement512` proves capacity in the
original native placement window for the enlarged request allowance. LPS and
the original final assumption allowlists are unchanged.

`ProofKit.Reusable.YM01` is selected from the explicit local
`theories/Runtime/SharedOverrides/YM01.v` to use the larger placement bound.
Its canonical shared c7 source remains unchanged for other consumers. This
source selection is recorded in the module map and source manifest.

The shared placement proof is owned by `proof-kit/theories/Libc/Composition/Allocator/Placement512.v`. `Exp.SmallMapBudget` remains a nominal adapter over each decoder’s existing allocator-state types; separating its preservation implementation would retain the same model-proof dependencies already present in `DrvBRes`. The final assembly discharges those preservation obligations.
