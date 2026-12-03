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
Require NativeWorld.Exp.HdJPre64b.
Require NativeWorld.Exp.HdJPreL.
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
(* Modified by Trevor Hansen, 2026-11: copied from HdJPA6.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJPA6: computation only.  HdJPA with HdJ15's invariants (HdJInv6), for the first call (PRE, HdJPre64b) and a
   later call (PREL, HdJPreL).  HdJPA:  The pre-open part of VNULL's >1024 certificate: HdJPre64b's tree with its 32 head
   placeholders filled against HdJ13's three invariants.  Inside the three nested CUJoins (outermost I1, then I2z, then
   I2n) the head targets sit, innermost first, as [I2n; I2z; I1] below the tree's own join scopes, so an arrival of
   group I2n / I2z / I1 gets offset 0 / 1 / 2. *)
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
From NativeWorld.Exp Require Import HdJInv6 HdJG DrvLRDefs DrvBDefs.
From NativeWorld.Exp Require DrvGen CfgRun VLU VLDefs HdJ15 HdJPre64b HdJPreL.
Import ListNotations. Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition XS : list Z := [NativeWorld.Exp.VLDefs.VL_SCAN; 0x7d4f0; RA_LIB].
Definition MB : nat := Z.to_nat 268435456.
Definition meas_of (P : sstate) : meas := MDown (SAlu Instr.ALU_SUB (SOff A_E 0) (nth 26 (ss_regs P) (SLit 0))).
Definition P1 : sstate := match NativeWorld.Exp.HdJ15.I1 with Some P => P | None => pj_first end.
Definition P2z : sstate := match NativeWorld.Exp.HdJ15.I2z with Some P => P | None => pj_first end.
Definition P2n : sstate := match NativeWorld.Exp.HdJ15.I2n with Some P => P | None => pj_first end.
Definition GS1 := NativeWorld.Exp.HdJ15.GS NativeWorld.Exp.HdJ15.G1.  Definition GS2z := NativeWorld.Exp.HdJ15.GS NativeWorld.Exp.HdJ15.G2z.  Definition GS2n := NativeWorld.Exp.HdJ15.GS NativeWorld.Exp.HdJ15.G2n.
Definition kof (r : option (sstate * nat)) : nat := match r with Some (_, k) => hkI k | None => O end.
Definition K1 := Eval vm_compute in kof NativeWorld.Exp.HdJ15.J1r.
Definition K2z := Eval vm_compute in kof NativeWorld.Exp.HdJ15.J2zr.
Definition K2n := Eval vm_compute in kof NativeWorld.Exp.HdJ15.J2nr.
Definition T1 : targetU := TJU P1 K1 GS1.
Definition T2z : targetU := TJU P2z K2z GS2z.
Definition T2n : targetU := TJU P2n K2n GS2n.
Definition cls (x : arrT) : nat * ren :=
  let '(_, (L, _, g)) := x in
  if gs_eqb g GS1 then (2%nat, hsig P1 GS1 L)
  else if fst (hgoto P2z GS2z L) then (1%nat, hsig P2z GS2z L)
  else (0%nat, hsig P2n GS2n L).
Definition PRA := Eval vm_compute in List.filter (fun x => fst x =? 1) (t_arr NativeWorld.Exp.HdJPre64b.GP).
Definition PSIG := Eval vm_compute in map cls PRA.
Eval vm_compute in (K1, K2z, K2n, length PRA, map fst PSIG).
Definition PRE := Eval vm_compute in fst (fillH (t_c NativeWorld.Exp.HdJPre64b.GP) PSIG).
Eval vm_compute in (nodesJ PRE, certLR_ok PRE, certB_live 0 PRE, fz_lt (tfzU []) K1, fz_lt (tfzU [T1]) K2z, fz_lt (tfzU [T2z; T1]) K2n).
Definition PRAL := Eval vm_compute in List.filter (fun x => fst x =? 1) (t_arr NativeWorld.Exp.HdJPreL.GP).
Definition PSIGL := Eval vm_compute in map cls PRAL.
Eval vm_compute in map fst PSIGL.
Definition PREL := Eval vm_compute in fst (fillH (t_c NativeWorld.Exp.HdJPreL.GP) PSIGL).
Eval vm_compute in (nodesJ PREL, certLR_ok PREL, certB_live 0 PREL).

End NativeWorldImage.
