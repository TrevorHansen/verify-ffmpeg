(* Experiment 6: the computed leaves of the loop-nest pieces and the cover checks between them. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YP0m YP0e YP09 YP02 YP0l YP0k YP03 YP06.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import FStep.
From Exp Require Import StepX LoopCov LoopX ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBWin ExtBLoop ExtBHint ExtBNe
  ExtBBridge Y216Nest.
Import ListNotations.
Open Scope Z_scope.

Definition KT := 199%nat.
Definition dummyB : bx := row_inv.
Definition frame_atoms : list nat := [AY; YEND; AU; UEND; AV; VEND; PKT; PEND] ++ seq 60 10 ++ seq 80 8 ++ [rA 2; rA 3; rA 4; rA 8; rA 9; rA 20; rA 21; rA 24; rA 25; rA 26; rA 27] ++ seq 100 32.
Definition row_params : list nat := frame_atoms ++ [rA 5; rA 7; rA 10; rA 13; rA 17; rA 28; rA 29; rA 30].
Definition W4l : list nat := [rA 5; rA 5; rA 5; rA 5].
Definition A1 : list (nat * afact) := [(KT, PTR); (rA 5, mkAF 1 (2 ^ 23) 0)].
Definition F1 : list (lin * lin) :=
  [ (([AY], 0), ([rA 6], -2)); ((rA 6 :: W4l, -2), ([YEND], 0));
    (([KT], 0), (rA 6 :: W4l, 0)); ((rA 6 :: W4l, 0), ([KT], 0));
    (([AU], 0), ([rA 14], 0)); (([rA 14; rA 5; rA 5], 0), ([UEND], 0));
    (([AV], 0), ([rA 15], 0)); (([rA 15; rA 5; rA 5], 0), ([VEND], 0));
    (([PKT], 0), ([rA 16], -4)); ((rA 16 :: W4l ++ W4l, -4), ([PEND], 0)) ].
Definition hintB : ren := [(aN, SOff (rA 5) 0)].

Section c. Context {fx : FPState}.
Definition rowLeaves : list bx := Eval vm_compute in match rowE with Some l => l | None => [] end.
Definition colExits : list bx := Eval vm_compute in match colE with Some l => l | None => [] end.
Definition Lx : bx := Eval vm_compute in nth 0 colExits dummyB.
Definition latchLeaves : list bx := Eval vm_compute in match latchE Lx with Some l => l | None => [] end.
Definition epiLeaves : list bx := Eval vm_compute in match epiE with Some l => l | None => [] end.
End c.

Definition Lexit0 := nth 0 rowLeaves dummyB.
Definition Lrow0 := nth 1 rowLeaves dummyB.
Definition Lcol := nth 2 rowLeaves dummyB.
Definition Lexit1 := nth 0 latchLeaves dummyB.
Definition Lrow1 := nth 1 latchLeaves dummyB.
Definition Lret := nth 0 epiLeaves dummyB.
Definition Lcol' : bx := add_factsB (set_regB Lcol 31 (SOff KT 0)) A1 F1.

Definition sig_row (L : bx) : ren := mk_ren row_params (bss row_inv) (bss L).
Definition sig_exit (L : bx) : ren := mk_ren frame_atoms (bss exit_inv) (bss L).
Definition sig_col : ren := hintB ++ mk_ren col_params (bss col_inv) (bss Lcol').
Definition cov_row (L : bx) : bool := bcovers row_params (sig_row L) row_inv L.
Definition cov_exit (L : bx) : bool := bcovers frame_atoms (sig_exit L) exit_inv L.
Definition cov_col : bool := bcovers col_params sig_col col_inv Lcol'.
