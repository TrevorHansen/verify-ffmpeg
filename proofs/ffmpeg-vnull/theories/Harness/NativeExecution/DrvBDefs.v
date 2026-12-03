From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation Mg := (@NativeWorld.Lib.Reusable.YN0l.Mg native_image_ctx) (only parsing).
Local Notation driveU_ok := (@NativeWorld.Exp.DrvUDefs.driveU_ok native_image_ctx) (only parsing).
Local Notation lin := (@NativeWorld.Lib.Reusable.YN0n.lin native_image_ctx) (only parsing).
(* DrvB: driveU (DrvUDefs) with a loop-stable resource part.  Only the resources change; the body checks are
   driveU_ok's, unchanged, so driveB_ok = driveU_ok && the live-count check below, and any other body checker
   (e.g. DrvV's) combines the same way.

   The resource invariant is per state, not a budget: DrvBRes.RK A |gs| (WF, EMP, KB, and at most Ub + |gs| live
   blocks, where gs is the ghost heap).  Every call keeps it as long as the ghost heap has at most Mg entries before
   each malloc/realloc(NULL), so the only number to check is certB_live: the largest ghost-heap length before an
   allocation, on any path.  A loop is walked once (its back edges cost nothing, since gs = gsI there), a join's
   rest from |gsJ|, a free removes one entry.  There is no multiplication by the rank bound, and no per-iteration
   budget is needed either: each call's res_ok comes from the structure at the call (Bal7a.struct_res). *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YK14 YO0i YO0f YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d FStep YN3v YL0c.
From NativeWorld.Lib.Reusable Require Import YL0o.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmPre AlPre PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs DrvRDefs Mset1 Drv5Defs.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require JoinDefs.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvLDefs DrvSDefs.
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs.
From Exp Require Import LinFM LinCov LinExit.
From Exp Require EngY LinStep.
From NativeWorld.Exp Require Import DrvUDefs.
Import ListNotations.

(* the largest ghost-heap length before an allocation, from a node whose ghost heap has n entries *)
Fixpoint certB_live (n : nat) (c : certU) : nat :=
match c with
| CULeaf | CUGoto _ _ => 0
| CUBranch t f | CUSplit0 t f => Nat.max (certB_live n t) (certB_live n f)
| CUPm s | CUReallocNull s => Nat.max n (certB_live (S n) s)
| CUFree c' => certB_live (pred n) c'
| CUFreeNull c' | CUMemset c' | CUMemcpy c' | CUMemcpy0 c' => certB_live n c'
| CUJoin _ _ gsJ s r => Nat.max (certB_live n s) (certB_live (length gsJ) r)
| CULoop _ _ b => certB_live n b
| CUScan _ cs => list_max (map (certB_live n) cs)
end.

Section d. Context {fx : FPState}.
Definition driveB_ok (lin : bool) (leaf_chk : nat -> list (nat * sv) -> sstate -> bool) (thr N : Z) (xs : list Z)
  (Mg : nat) (ts : list targetU) (c : certU) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : bool :=
driveU_ok lin leaf_chk thr N xs ts c ss0 k gs && Nat.leb (certB_live (length gs) c) Mg.
End d.

End NativeWorldImage.
