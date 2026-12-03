(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* GENERATED EXPORT, do not edit: runs/z12-concrete/scripts/gen_exports.py (ZERO12V binding exports, SCRATCH,
   untrusted printing; bound to the concrete record only by the generated binding gate Z12Bindings).
   Slot EM_FIRST.  ORIGINAL accepted run runs/zero12v-pipe3/walk/Z12Empty_first (its own extracted build; certificate from its marshal) *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From Exp Require Import LoopX.
From NativeWorld.Exp Require Import DrvUDefs DrvJCDefs.
From Exp Require Import LoopCov.
Require NativeWorld.Exp.DrvGen.
Import ListNotations. Open Scope Z_scope.
Definition P : sstate :=
(YP0l.mkSST 517680%Z [(YP0m.SLit 0%Z);
 (YP0m.SLit 517404%Z);
 (YP0m.SOff 0%nat 0%Z);
 (YP0m.SOff 3%nat 0%Z);
 (YP0m.SLit 2198880%Z);
 (YP0m.SOff 5%nat 0%Z);
 (YP0m.SOff 6%nat 0%Z);
 (YP0m.SOff 7%nat 0%Z);
 (YP0m.SOff 8%nat 0%Z);
 (YP0m.SOff 9%nat 0%Z);
 (YP0m.SOff 10%nat 0%Z);
 (YP0m.SOff 11%nat 0%Z);
 (YP0m.SOff 12%nat 0%Z);
 (YP0m.SOff 13%nat 0%Z);
 (YP0m.SOff 14%nat 0%Z);
 (YP0m.SOff 15%nat 0%Z);
 (YP0m.SOff 16%nat 0%Z);
 (YP0m.SOff 17%nat 0%Z);
 (YP0m.SOff 18%nat 0%Z);
 (YP0m.SOff 19%nat 0%Z);
 (YP0m.SOff 20%nat 0%Z);
 (YP0m.SOff 21%nat 0%Z);
 (YP0m.SOff 22%nat 0%Z);
 (YP0m.SOff 23%nat 0%Z);
 (YP0m.SOff 24%nat 0%Z);
 (YP0m.SOff 25%nat 0%Z);
 (YP0m.SOff 26%nat 0%Z);
 (YP0m.SOff 27%nat 0%Z);
 (YP0m.SOff 28%nat 0%Z);
 (YP0m.SOff 29%nat 0%Z);
 (YP0m.SOff 30%nat 0%Z);
 (YP0m.SOff 31%nat 0%Z)] [(YP0m.SOff (N.to_nat 100%N) 0%Z);
 (YP0m.SOff (N.to_nat 101%N) 0%Z);
 (YP0m.SOff (N.to_nat 102%N) 0%Z);
 (YP0m.SOff (N.to_nat 103%N) 0%Z);
 (YP0m.SOff (N.to_nat 104%N) 0%Z);
 (YP0m.SOff (N.to_nat 105%N) 0%Z);
 (YP0m.SOff (N.to_nat 106%N) 0%Z);
 (YP0m.SOff (N.to_nat 107%N) 0%Z);
 (YP0m.SOff (N.to_nat 108%N) 0%Z);
 (YP0m.SOff (N.to_nat 109%N) 0%Z);
 (YP0m.SOff (N.to_nat 110%N) 0%Z);
 (YP0m.SOff (N.to_nat 111%N) 0%Z);
 (YP0m.SOff (N.to_nat 112%N) 0%Z);
 (YP0m.SOff (N.to_nat 113%N) 0%Z);
 (YP0m.SOff (N.to_nat 114%N) 0%Z);
 (YP0m.SOff (N.to_nat 115%N) 0%Z);
 (YP0m.SOff (N.to_nat 116%N) 0%Z);
 (YP0m.SOff (N.to_nat 117%N) 0%Z);
 (YP0m.SOff (N.to_nat 118%N) 0%Z);
 (YP0m.SOff (N.to_nat 119%N) 0%Z);
 (YP0m.SOff (N.to_nat 120%N) 0%Z);
 (YP0m.SOff (N.to_nat 121%N) 0%Z);
 (YP0m.SOff (N.to_nat 122%N) 0%Z);
 (YP0m.SOff (N.to_nat 123%N) 0%Z);
 (YP0m.SOff (N.to_nat 124%N) 0%Z);
 (YP0m.SOff (N.to_nat 125%N) 0%Z);
 (YP0m.SOff (N.to_nat 126%N) 0%Z);
 (YP0m.SOff (N.to_nat 127%N) 0%Z);
 (YP0m.SOff (N.to_nat 128%N) 0%Z);
 (YP0m.SOff (N.to_nat 129%N) 0%Z);
 (YP0m.SOff (N.to_nat 130%N) 0%Z);
 (YP0m.SOff (N.to_nat 131%N) 0%Z)] [(YP09.mkRegion (Some 0%nat) (-16384)%Z 0%Z (-16384)%Z 0%Z []);
 (YP09.mkRegion None 65536%Z 512000%Z 0%Z 0%Z [(YP09.mkChunk 65536%Z (YP09.CImg 154524%Z));
 (YP09.mkChunk 220168%Z (YP09.CImg 291832%Z))]);
 (YP09.mkRegion None 512000%Z 1921024%Z 0%Z 0%Z [(YP09.mkChunk 512000%Z (YP09.CImg 1409024%Z))]);
 (YP09.mkRegion None 1921024%Z 2068480%Z 0%Z 0%Z [(YP09.mkChunk 1921024%Z (YP09.CImg 146016%Z));
 (YP09.mkChunk 2067048%Z (YP09.CImg 1432%Z))]);
 (YP09.mkRegion None 2068480%Z 2071224%Z 0%Z 0%Z []);
 (YP09.mkRegion None 2071224%Z 2071232%Z 2071224%Z 2071232%Z [(YP09.mkChunk 2071224%Z (YP09.CVal 4%N (YP0m.SOff 40%nat 0%Z)));
 (YP09.mkChunk 2071228%Z (YP09.CVal 4%N (YP0m.SOff 41%nat 0%Z)))]);
 (YP09.mkRegion None 2071232%Z 2071256%Z 0%Z 0%Z [(YP09.mkChunk 2071240%Z (YP09.CImg 8%Z))]);
 (YP09.mkRegion None 2071256%Z 2071260%Z 2071256%Z 2071260%Z [(YP09.mkChunk 2071256%Z (YP09.CVal 4%N (YP0m.SOff 43%nat 0%Z)))]);
 (YP09.mkRegion None 2071260%Z 2138800%Z 0%Z 0%Z [(YP09.mkChunk 2071264%Z (YP09.CImg 8%Z))]);
 (YP09.mkRegion None 2138800%Z 2138824%Z 2138800%Z 2138824%Z [(YP09.mkChunk 2138800%Z (YP09.CVal 8%N (YP0m.SLit 0%Z)))]);
 (YP09.mkRegion None 2138824%Z 2141968%Z 0%Z 0%Z []);
 (YP09.mkRegion None 2141968%Z 2141976%Z 2141968%Z 2141976%Z []);
 (YP09.mkRegion None 2141976%Z 2198716%Z 0%Z 0%Z []);
 (YP09.mkRegion None 2198716%Z 2198720%Z 2198716%Z 2198720%Z []);
 (YP09.mkRegion None 2198720%Z 2334720%Z 0%Z 0%Z [(YP09.mkChunk 2331656%Z (YP09.CImg 4%Z))])] None (YP0m.mkFacts [(0%nat, (YP0m.mkAF 140735332499456%Z 140737488355328%Z 4%Z));
 (11%nat, (YP0m.mkAF 0%Z 0%Z 0%Z));
 (10%nat, (YP0m.mkAF 4096%Z 140737488355328%Z 0%Z))] [] [])).
Definition stops : list Z :=
[520908%Z;
 522368%Z;
 517404%Z].
Definition targets : list (sstate * nat * list (nat * sv)) :=
[].
Definition certificate : certU :=
(DrvUDefs.CUBranch (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUMemcpy (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFree (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull DrvUDefs.CULeaf)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) (DrvUDefs.CUBranch (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUMemcpy (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFree (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull DrvUDefs.CULeaf)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUMemcpy (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUPm (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFree (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFreeNull (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull (DrvUDefs.CUMemset (DrvUDefs.CUFree (DrvUDefs.CUFreeNull DrvUDefs.CULeaf)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))).
Definition K : nat := NativeWorld.Exp.DrvGen.K0.
Definition G : list (nat * sv) := [].
