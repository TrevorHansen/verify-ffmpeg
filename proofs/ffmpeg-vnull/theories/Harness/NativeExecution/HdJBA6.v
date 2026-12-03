From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgRun.
Require NativeWorld.Exp.DrvBDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJG.
Require NativeWorld.Exp.DrvJG2.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.HdJ15.
Require NativeWorld.Exp.HdJG.
Require NativeWorld.Exp.HdJInv6.
Require NativeWorld.Exp.HdJM1.
Require NativeWorld.Exp.HdJM2n.
Require NativeWorld.Exp.HdJM2z.
Require NativeWorld.Exp.HdJPA6.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLU.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJBA6.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJBA6: computation only.  HdJBA on HdJPA6 / HdJM* (HdJInv6), with FULLL, the same certificate over PREL for a
   later call.  HdJBA:  The three loop bodies of VNULL's >1024 certificate (HdJM1 / HdJM2z / HdJM2n's trees with
   their back-edge placeholders filled, index 0 = the CULoop's own target) and the whole certificate
     FULL = CUJoin P1 K1 GS1 (CUJoin P2z K2z GS2z (CUJoin P2n K2n GS2n PRE (CULoop M2n MB B2n)) (CULoop M2z MB B2z))
                          (CULoop M1 MB B1). *)
From Stdlib Require Import ZArith NArith List Bool.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01 YL07.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0d YL08.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import DrvDefs DrvUDefs DrvWDefs CfgDefs DrvJG DrvJG2 LeafDefs DrvJ2Ent DrvJ2Defs DrvJ2LDefs.
From Exp Require Import LoopCov.
From NativeWorld.Exp Require Import DrvLDefs.
From Exp Require Import LoopX LinFM LinCov.
From NativeWorld.Exp Require Import HdJInv6 HdJG DrvLRDefs DrvBDefs HdJPA6.
From NativeWorld.Exp Require DrvGen CfgRun VLU VLDefs HdJ15 HdJM1 HdJM2z HdJM2n.
Import ListNotations. Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition body (G : grT) (P : sstate) (gs : list (nat * sv)) : certU :=
  fst (fillH (t_c G) (map (fun x => let '(_, (L, _, _)) := x in (0%nat, hsig P gs L)) (List.filter (fun x => fst x =? 1) (t_arr G)))).
Definition B1 := Eval vm_compute in body NativeWorld.Exp.HdJM1.GB P1 GS1.
Definition B2z := Eval vm_compute in body NativeWorld.Exp.HdJM2z.GB P2z GS2z.
Definition B2n := Eval vm_compute in body NativeWorld.Exp.HdJM2n.GB P2n GS2n.
Eval vm_compute in ((NativeWorld.Exp.HdJM1.KI, NativeWorld.Exp.HdJM2z.KI, NativeWorld.Exp.HdJM2n.KI), (K1, K2z, K2n), (nodesJ B1, nodesJ B2z, nodesJ B2n), map (fun c => (certLR_ok c, certB_live 0 c)) [B1; B2z; B2n]).
Definition L1 : certU := CULoop (meas_of P1) MB B1.
Definition L2z : certU := CULoop (meas_of P2z) MB B2z.
Definition L2n : certU := CULoop (meas_of P2n) MB B2n.
Definition FULL : certU := CUJoin P1 K1 GS1 (CUJoin P2z K2z GS2z (CUJoin P2n K2n GS2n PRE L2n) L2z) L1.
Eval vm_compute in (certLR_ok FULL, certB_live 0 FULL).
Definition FULLL : certU := CUJoin P1 K1 GS1 (CUJoin P2z K2z GS2z (CUJoin P2n K2n GS2n PREL L2n) L2z) L1.
Eval vm_compute in (certLR_ok FULLL, certB_live 0 FULLL).

End NativeWorldImage.
