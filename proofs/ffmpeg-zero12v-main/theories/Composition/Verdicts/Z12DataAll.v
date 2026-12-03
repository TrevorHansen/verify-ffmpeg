(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* GENERATED (runs/zero12v-split/scripts/gen_queue_z12.py, installed by runs/z12-concrete; SCRATCH, B155): the
   concrete data record of type ZERO12VVerdictDefs.Z12Data (81 fields), built from the 43 accepted certificate prints
   and the heads they were accepted against (small/zeroed: the weakened forgetA heads printed from the same body
   marshals; runs/v210x-binding-fix-kh1 zero-kernel01).  Body below the header is byte-identical to the staged file. *)
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DBpcsFirst NativeWorld.VSkel.Z12Data.Z12DBpcsLater NativeWorld.VSkel.Z12Data.Z12DBpcstFirst NativeWorld.VSkel.Z12Data.Z12DBpcstLater NativeWorld.VSkel.Z12Data.Z12DDimsFirst NativeWorld.VSkel.Z12Data.Z12DDimsLater NativeWorld.VSkel.Z12Data.Z12DDimstFirst NativeWorld.VSkel.Z12Data.Z12DDimstLater NativeWorld.VSkel.Z12Data.Z12DEmFirst NativeWorld.VSkel.Z12Data.Z12DEmLater NativeWorld.VSkel.Z12Data.Z12DHL0 NativeWorld.VSkel.Z12Data.Z12DHL1 NativeWorld.VSkel.Z12Data.Z12DHL2 NativeWorld.VSkel.Z12Data.Z12DHT0 NativeWorld.VSkel.Z12Data.Z12DHT1 NativeWorld.VSkel.Z12Data.Z12DHT2 NativeWorld.VSkel.Z12Data.Z12DPosFirst NativeWorld.VSkel.Z12Data.Z12DPosLater NativeWorld.VSkel.Z12Data.Z12DSmBody NativeWorld.VSkel.Z12Data.Z12DSmFirst NativeWorld.VSkel.Z12Data.Z12DSmLater NativeWorld.VSkel.Z12Data.Z12DTailFirst NativeWorld.VSkel.Z12Data.Z12DTailLater NativeWorld.VSkel.Z12Data.Z12DZB00 NativeWorld.VSkel.Z12Data.Z12DZB01 NativeWorld.VSkel.Z12Data.Z12DZB02 NativeWorld.VSkel.Z12Data.Z12DZB10 NativeWorld.VSkel.Z12Data.Z12DZB11 NativeWorld.VSkel.Z12Data.Z12DZB12 NativeWorld.VSkel.Z12Data.Z12DZB20 NativeWorld.VSkel.Z12Data.Z12DZB21 NativeWorld.VSkel.Z12Data.Z12DZB22 NativeWorld.VSkel.Z12Data.Z12DZB30 NativeWorld.VSkel.Z12Data.Z12DZB31 NativeWorld.VSkel.Z12Data.Z12DZB32 NativeWorld.VSkel.Z12Data.Z12DZF0 NativeWorld.VSkel.Z12Data.Z12DZF1 NativeWorld.VSkel.Z12Data.Z12DZF2 NativeWorld.VSkel.Z12Data.Z12DZF3 NativeWorld.VSkel.Z12Data.Z12DZL0 NativeWorld.VSkel.Z12Data.Z12DZL1 NativeWorld.VSkel.Z12Data.Z12DZL2 NativeWorld.VSkel.Z12Data.Z12DZL3 NativeWorld.VSkel.Z12Data.Z12HPos NativeWorld.VSkel.Z12Data.Z12HSmall NativeWorld.VSkel.Z12Data.Z12HTail NativeWorld.VSkel.Z12Data.Z12HZero.
Definition Z12DataAll : Z12Data := {|
  SM_FIRST := NativeWorld.VSkel.Z12Data.Z12DSmFirst.SM_FIRST;
  SM_LATER := NativeWorld.VSkel.Z12Data.Z12DSmLater.SM_LATER;
  DIMS_FIRST := NativeWorld.VSkel.Z12Data.Z12DDimsFirst.DIMS_FIRST;
  DIMS_LATER := NativeWorld.VSkel.Z12Data.Z12DDimsLater.DIMS_LATER;
  DIMST_FIRST := NativeWorld.VSkel.Z12Data.Z12DDimstFirst.DIMST_FIRST;
  DIMST_LATER := NativeWorld.VSkel.Z12Data.Z12DDimstLater.DIMST_LATER;
  EM_FIRST := NativeWorld.VSkel.Z12Data.Z12DEmFirst.EM_FIRST;
  EM_LATER := NativeWorld.VSkel.Z12Data.Z12DEmLater.EM_LATER;
  ZF0 := NativeWorld.VSkel.Z12Data.Z12DZF0.ZF0;
  ZL0 := NativeWorld.VSkel.Z12Data.Z12DZL0.ZL0;
  ZF1 := NativeWorld.VSkel.Z12Data.Z12DZF1.ZF1;
  ZL1 := NativeWorld.VSkel.Z12Data.Z12DZL1.ZL1;
  ZF2 := NativeWorld.VSkel.Z12Data.Z12DZF2.ZF2;
  ZL2 := NativeWorld.VSkel.Z12Data.Z12DZL2.ZL2;
  ZF3 := NativeWorld.VSkel.Z12Data.Z12DZF3.ZF3;
  ZL3 := NativeWorld.VSkel.Z12Data.Z12DZL3.ZL3;
  POS_FIRST := NativeWorld.VSkel.Z12Data.Z12DPosFirst.POS_FIRST;
  POS_LATER := NativeWorld.VSkel.Z12Data.Z12DPosLater.POS_LATER;
  TAIL_FIRST := NativeWorld.VSkel.Z12Data.Z12DTailFirst.TAIL_FIRST;
  TAIL_LATER := NativeWorld.VSkel.Z12Data.Z12DTailLater.TAIL_LATER;
  BPCS_FIRST := NativeWorld.VSkel.Z12Data.Z12DBpcsFirst.BPCS_FIRST;
  BPCS_LATER := NativeWorld.VSkel.Z12Data.Z12DBpcsLater.BPCS_LATER;
  BPCST_FIRST := NativeWorld.VSkel.Z12Data.Z12DBpcstFirst.BPCST_FIRST;
  BPCST_LATER := NativeWorld.VSkel.Z12Data.Z12DBpcstLater.BPCST_LATER;
  SM_BODY := NativeWorld.VSkel.Z12Data.Z12DSmBody.SM_BODY;
  ZB00 := NativeWorld.VSkel.Z12Data.Z12DZB00.ZB00;
  ZB01 := NativeWorld.VSkel.Z12Data.Z12DZB01.ZB01;
  ZB02 := NativeWorld.VSkel.Z12Data.Z12DZB02.ZB02;
  ZB10 := NativeWorld.VSkel.Z12Data.Z12DZB10.ZB10;
  ZB11 := NativeWorld.VSkel.Z12Data.Z12DZB11.ZB11;
  ZB12 := NativeWorld.VSkel.Z12Data.Z12DZB12.ZB12;
  ZB20 := NativeWorld.VSkel.Z12Data.Z12DZB20.ZB20;
  ZB21 := NativeWorld.VSkel.Z12Data.Z12DZB21.ZB21;
  ZB22 := NativeWorld.VSkel.Z12Data.Z12DZB22.ZB22;
  ZB30 := NativeWorld.VSkel.Z12Data.Z12DZB30.ZB30;
  ZB31 := NativeWorld.VSkel.Z12Data.Z12DZB31.ZB31;
  ZB32 := NativeWorld.VSkel.Z12Data.Z12DZB32.ZB32;
  HL0_NEST := NativeWorld.VSkel.Z12Data.Z12DHL0.HL0_NEST;
  HL1_NEST := NativeWorld.VSkel.Z12Data.Z12DHL1.HL1_NEST;
  HL2_NEST := NativeWorld.VSkel.Z12Data.Z12DHL2.HL2_NEST;
  HT0_NEST := NativeWorld.VSkel.Z12Data.Z12DHT0.HT0_NEST;
  HT1_NEST := NativeWorld.VSkel.Z12Data.Z12DHT1.HT1_NEST;
  HT2_NEST := NativeWorld.VSkel.Z12Data.Z12DHT2.HT2_NEST;
  POS_P0 := NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH0_P;
  POS_G0 := NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH0_G;
  TAIL_P0 := NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH0_P;
  TAIL_G0 := NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH0_G;
  POS_P1 := NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH1_P;
  POS_G1 := NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH1_G;
  TAIL_P1 := NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH1_P;
  TAIL_G1 := NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH1_G;
  POS_P2 := NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH2_P;
  POS_G2 := NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH2_G;
  TAIL_P2 := NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH2_P;
  TAIL_G2 := NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH2_G;
  SM_Q := NativeWorld.VSkel.Z12Data.Z12HSmall.Z12SQ_P;
  SM_GQ := NativeWorld.VSkel.Z12Data.Z12HSmall.Z12SQ_G;
  ZP00 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH00_P;
  ZG00 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH00_G;
  ZP01 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH01_P;
  ZG01 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH01_G;
  ZP02 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH02_P;
  ZG02 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH02_G;
  ZP10 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH10_P;
  ZG10 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH10_G;
  ZP11 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH11_P;
  ZG11 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH11_G;
  ZP12 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH12_P;
  ZG12 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH12_G;
  ZP20 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH20_P;
  ZG20 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH20_G;
  ZP21 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH21_P;
  ZG21 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH21_G;
  ZP22 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH22_P;
  ZG22 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH22_G;
  ZP30 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH30_P;
  ZG30 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH30_G;
  ZP31 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH31_P;
  ZG31 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH31_G;
  ZP32 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH32_P;
  ZG32 := NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH32_G
|}.
