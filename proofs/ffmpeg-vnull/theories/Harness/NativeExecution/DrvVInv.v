From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.VL1.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation END := (@NativeWorld.Exp.VLInv.END native_image_ctx) (only parsing).
(* DrvVInv: computation only.  VLInv's loop-head invariant INV0 with the end pointer as an atom AE (246): register
   s9 = AE, the conditions on in + size restated on AE, and the fact AE = in + size (a condition, for LinFM).  The
   extent layer (ExtLin.lin_le / ExtBDef.cond_lin) reads relations only between atoms, so the scan's p + 9 <= end
   and its loop condition need end to be an atom. *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.Riscv Require Import Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP0l YP09 YP06 YP02 YP0e.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import FStep.
From NativeWorld Require Import ZImage.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import LoopX LoopCov JoinCov LinFM LinCov.
From NativeWorld.Exp Require Import BigV Drv6Defs VLDefs VL1 VLInv.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.

Definition AE : nat := 246.
Fixpoint rep_end (v : sv) : sv :=
  if sv_eqb v END then SOff AE 0 else
  match v with
  | SAlu op a b => SAlu op (rep_end a) (rep_end b)
  | SAluw op a b => SAluw op (rep_end a) (rep_end b)
  | SMd op a b => SMd op (rep_end a) (rep_end b)
  | SMdw op a b => SMdw op (rep_end a) (rep_end b)
  | SExt sg w a => SExt sg w (rep_end a)
  | _ => v
  end.
Definition rep_cond (c : acond) : acond := mkAC (ac_c c) (rep_end (ac_a c)) (rep_end (ac_b c)).
Definition INV1 : sstate := Eval vm_compute in
  let G := ss_facts INV0 in
  mkSST (ss_pc INV0) (map rep_end (ss_regs INV0)) (ss_fregs INV0) (ss_mem INV0) (ss_resv INV0)
    (mkFacts (f_atoms G)
             (mkAC BC_EQ (SOff AE 0) END :: map rep_cond (f_conds G)) (f_alias G)).
Definition M_E1 : meas := MDown (SAlu ALU_SUB (SOff AE 0) (SOff AD 0)).

Definition fixedI1 : list nat := map fst GSI ++ [0%nat; 10%nat; 11%nat].
Time Eval vm_compute in map (fun L => let '(s, bad) := ren_by_au fixedI1 INV1 L in
   (bad, ss_covers3L (map fst GSI) s INV1 L)) ARR.
Eval vm_compute in lin_ub (ss_facts INV1) (SOff AE 0) (af_hi blk_fact + 1024).
Eval vm_compute in (nth 9 (ss_regs INV1) (SLit 0), f_conds (ss_facts INV1), lin_ub (ss_facts INV1) (SAlu ALU_SUB (SOff AE 0) (SOff AD 0)) 1024).

End NativeWorldImage.
