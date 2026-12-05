(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From NativeWorld.Exp Require Import ZERO12VNetStart.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer Require Statements.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VTop.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VVerdictDefs ZERO12VVerdictAssembly.
From NativeWorld.ZERO12V.Composition.Verdicts Require Import Z12DataAll.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VPremises.
Require NativeWorld.ZERO12V.Final.ZERO12VFinal.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VPosFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VPosLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VHL0.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VHL1.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VHL2.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VSmFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VSmLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VSmBody.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VEmFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VEmLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VDimsFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VDimsLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VDimstFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VDimstLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VBpcsFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VBpcsLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VBpcstFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VBpcstLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VTailFirst.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VTailLater.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VHT0.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VHT1.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VHT2.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZF0.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZF1.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZF2.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZF3.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZL0.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZL1.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZL2.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZL3.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB00.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB01.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB02.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB10.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB11.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB12.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB20.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB21.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB22.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB30.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB31.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12VZB32.

Definition zero12v_verified :
  Statements.plain_halts /\ (forall image : NativeRunImage, @zero12v_contract_exact_on image RIa BdA (fun _ => True)) :=
  ZERO12VFinal.zero12v_top
    Z12VPosFirst.v_pos_first
    Z12VPosLater.v_pos_later
    Z12VHL0.v_hl0_nest
    Z12VHL1.v_hl1_nest
    Z12VHL2.v_hl2_nest
    Z12VSmFirst.v_sm_first
    Z12VSmLater.v_sm_later
    Z12VSmBody.v_sm_body
    Z12VEmFirst.v_em_first
    Z12VEmLater.v_em_later
    Z12VDimsFirst.v_dims_first
    Z12VDimsLater.v_dims_later
    Z12VDimstFirst.v_dimst_first
    Z12VDimstLater.v_dimst_later
    Z12VBpcsFirst.v_bpcs_first
    Z12VBpcsLater.v_bpcs_later
    Z12VBpcstFirst.v_bpcst_first
    Z12VBpcstLater.v_bpcst_later
    Z12VTailFirst.v_tail_first
    Z12VTailLater.v_tail_later
    Z12VHT0.v_ht0_nest
    Z12VHT1.v_ht1_nest
    Z12VHT2.v_ht2_nest
    Z12VZF0.v_zf0
    Z12VZF1.v_zf1
    Z12VZF2.v_zf2
    Z12VZF3.v_zf3
    Z12VZL0.v_zl0
    Z12VZL1.v_zl1
    Z12VZL2.v_zl2
    Z12VZL3.v_zl3
    Z12VZB00.v_zb00
    Z12VZB01.v_zb01
    Z12VZB02.v_zb02
    Z12VZB10.v_zb10
    Z12VZB11.v_zb11
    Z12VZB12.v_zb12
    Z12VZB20.v_zb20
    Z12VZB21.v_zb21
    Z12VZB22.v_zb22
    Z12VZB30.v_zb30
    Z12VZB31.v_zb31
    Z12VZB32.v_zb32.
