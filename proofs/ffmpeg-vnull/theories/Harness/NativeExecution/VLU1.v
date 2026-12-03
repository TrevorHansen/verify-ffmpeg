From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.PLDefs.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.Exp.VLU.
Require NativeWorld.Exp.WireEnt.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation M_E := (@NativeWorld.Exp.VLInv.M_E native_image_ctx) (only parsing).
Local Notation genUV := (@NativeWorld.Exp.VLU.genUV native_image_ctx) (only parsing).
Local Notation uexp := (@NativeWorld.Exp.VLU.uexp native_image_ctx) (only parsing).
Local Notation vl_entry := (@NativeWorld.Exp.VLDefs.vl_entry native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
(* VLU1: computation only.  VNULL's whole-harness certificate under driveU (VLU.driveUV_ok, lin = true):
     CUJoin INV0 KI GSI entry (CULoop M_E 1024 body)
   entry: vl_entry to the head (CUGoto 0) and the size = 0 side through the teardown to the return;
   body: one step from INV0, the scan (CUScan), the packet path, back edges CUGoto 0, exits inline to the return. *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.Riscv Require Import Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP0l YP09 YP06 YP02 YP0e.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import FStep.
From NativeWorld Require Import ZImage.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import DrvLDefs.
From Exp Require Import LoopX LoopCov JoinCov LinFM LinCov.
From NativeWorld.Exp Require Import BigV Drv6Defs DrvUDefs VLDefs VLInv VLU.
From NativeWorld.Exp Require WireEnt PLDefs.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.

Definition XSU : list Z := [VL_SCAN].
Definition NU : Z := RES_N.
Definition leafU (k : nat) (gs : list (nat * sv)) (ss : sstate) : bool :=
  NativeWorld.Exp.WireEnt.wire_leaf k (gbL (ss_facts ss) gs) ss || lin_unsat (ss_facts ss).
Definition TJ0 : targetU := TJU INV0 KI GSI.
Definition TL0 : targetU := TLU INV0 KI GSI M_E.
Definition H1 : sstate := Eval vm_compute in fst (run_stopsUV true 1 (fun _ => false) (coalesce_ss INV0)).
Time Definition PREU : certU := Eval vm_compute in genUV true 64 XSU 300 [TJ0] vl_entry NativeWorld.Exp.PLDefs.K0 GS0.
Time Definition BODYU : certU := genUV true 64 XSU 400 [TL0; TJ0] H1 KI GSI.
Definition FULLU : certU := CUJoin INV0 KI GSI PREU (CULoop M_E 1024 BODYU).

(* shape: nodes, leaves, gotos, branches, pm, free, free(NULL), realloc, memset, memcpy, split0, memcpy0, scans *)
Definition uone (i : nat) : list nat := map (fun j => if Nat.eqb i j then 1%nat else 0%nat) (seq 0 13).
Fixpoint ushape (c : certU) : list nat :=
match c with
| CULeaf => vadd (uone 0) (uone 1)
| CUGoto _ _ => vadd (uone 0) (uone 2)
| CUBranch t f => vadd (vadd (uone 0) (uone 3)) (vadd (ushape t) (ushape f))
| CUPm c' => vadd (vadd (uone 0) (uone 4)) (ushape c')
| CUFree c' => vadd (vadd (uone 0) (uone 5)) (ushape c')
| CUFreeNull c' => vadd (vadd (uone 0) (uone 6)) (ushape c')
| CUReallocNull c' => vadd (vadd (uone 0) (uone 7)) (ushape c')
| CUMemset c' => vadd (vadd (uone 0) (uone 8)) (ushape c')
| CUMemcpy c' => vadd (vadd (uone 0) (uone 9)) (ushape c')
| CUSplit0 a b => vadd (vadd (uone 0) (uone 10)) (vadd (ushape a) (ushape b))
| CUMemcpy0 c' => vadd (vadd (uone 0) (uone 11)) (ushape c')
| CUScan _ cs => vadd (vadd (uone 0) (uone 12))
    ((fix go (l : list certU) : list nat := match l with [] => repeat 0%nat 13 | x :: t => vadd (ushape x) (go t) end) cs)
| CUJoin _ _ _ s r => vadd (uone 0) (vadd (ushape s) (ushape r))
| CULoop _ _ b => vadd (uone 0) (ushape b)
end.
Eval vm_compute in (ushape PREU, ushape BODYU).
(* the verdict *)
(* run 2026-11-10: FULLU = false (177 s); PREU alone under [TJ0] = true (136 s) *)
(* Time Eval vm_compute in driveUV_ok true leafU 64 NU XSU [] FULLU vl_entry PLDefs.K0 GS0. *)
(* Time Eval vm_compute in driveUV_ok true leafU 64 NU XSU [TJ0] PREU vl_entry PLDefs.K0 GS0. *)
(* the loop node's own checks *)
Eval vm_compute in (meas_bndU (ss_facts INV0) M_E 1024, fz_lt (meas_atoms M_E) KI,
  wr_checkb (ss_facts (coalesce_ss INV0)) DKEEP (gbL (ss_facts INV0) GSI) (ss_mem (coalesce_ss INV0)), fz_lt [] KI).
(* every failing check *)
(* FPRE: [] expected (PREU checks) *)
Definition FPRE : list vf := [].
(* uexp true leafU 64 NU XSU 300 [TJ0] vl_entry PLDefs.K0 GS0. *)
Time Definition FBODY := uexp true leafU 64 NU XSU 400 [TL0; TJ0] H1 KI GSI.
Eval vm_compute in map (fun f => (f_code f, f_pc f, f_k f)) FPRE.
Eval vm_compute in map (fun f => (f_code f, f_pc f, f_k f, f_info f)) FBODY.
Eval vm_compute in certU_allocs [] FULLU.

End NativeWorldImage.
