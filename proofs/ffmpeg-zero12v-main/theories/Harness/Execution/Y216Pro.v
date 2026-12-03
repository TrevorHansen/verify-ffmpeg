(* Experiment 6: the prologue after ff_get_buffer returned (0x94f44) to the first row head, or the exit when
   height <= 0.  Extra atoms: 80 width, 81 height (avctx), 82..84 pic->data[0..2], 85..87 pic->linesize[0..2]. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem.
From ProofKit.Reusable Require Import
  YK11 YK0h YK0i YP0m YP0e YP09 YP02 YP0l YP0k YP03 YP06.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import FStep.
From Exp Require Import StepX LoopCov LoopX ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBWin ExtBLoop Y216Nest.
Import ListNotations.
Open Scope Z_scope.

Definition POST_CALL : Z := 0x94f44.
Definition pro_regs : list sv :=
  map (fun i => match i with 0 => SLit 0 | 10 => SLit 0 | _ => SOff (rA i) 0 end)%nat (seq 0 32).
Definition pro_facts : facts :=
  mkFacts (param_facts ++ [(80%nat, mkAF 1 16384 0); (81%nat, mkAF 0 16384 0);
                           (85%nat, mkAF 0 (2 ^ 24) 0); (86%nat, mkAF 0 (2 ^ 24) 0); (87%nat, mkAF 0 (2 ^ 24) 0);
                           (rA 18, mkAF 0 16384 0)]) [] [].
Definition pro_inv : bx :=
  BX (SX (mkSST POST_CALL pro_regs frs frame_mem None pro_facts) (XS planes [])) pktx [] [] FL.
Section run. Context {fx : FPState}.
Definition proE := exploreB nsegs ntbl 200 [ROW_HEAD; ROW_EXIT] 4 pro_inv.
End run.

Section c. Context {fx : FPState}.
Definition proLeaves : list bx := Eval vm_compute in match proE with Some l => l | None => [] end.
End c.
From Exp Require Import Y216NestCert.
Definition Lpexit := nth 0 proLeaves dummyB.
Definition Lprow := nth 1 proLeaves dummyB.
Definition sig_pro : ren := mk_ren frame_atoms (bss row_inv) (bss Lprow).
Definition cov_pro_row : bool := bcovers frame_atoms sig_pro row_inv Lprow.
Definition cov_pro_exit : bool := cov_exit Lpexit.
