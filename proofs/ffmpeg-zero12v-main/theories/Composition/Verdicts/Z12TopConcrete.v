(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* GENERATED (runs/z12-concrete; SCRATCH, B155): ZERO12V's top theorem instantiated at the concrete data record
   Z12DataAll (the 43 accepted certificate prints and the heads they were accepted against; small/zeroed heads are the
   weakened forgetA heads).  Hypotheses: exactly the same 43 named verdict statements V_*, now at that record.
   CONDITIONAL: no kernel verdict exists; it is NOT a proof of plain_halts or of the exact statement. *)
From Stdlib Require Import ZArith NArith List.
From NativeWorld Require Import NativeRunImage.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Exp Require Import ZERO12VNetStart.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer Require Statements.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VTop ZERO12VVerdictDefs ZERO12VVerdictAssembly.
From NativeWorld.ZERO12V.Composition.Verdicts Require Import Z12DataAll.

Theorem zero12v_top_concrete :
  V_POS_FIRST Z12DataAll -> V_POS_LATER Z12DataAll -> V_HL0 Z12DataAll -> V_HL1 Z12DataAll -> V_HL2 Z12DataAll ->
  V_SM_FIRST Z12DataAll -> V_SM_LATER Z12DataAll -> V_SM_BODY Z12DataAll ->
  V_EM_FIRST Z12DataAll -> V_EM_LATER Z12DataAll ->
  V_DIMS_FIRST Z12DataAll -> V_DIMS_LATER Z12DataAll -> V_DIMST_FIRST Z12DataAll -> V_DIMST_LATER Z12DataAll ->
  V_BPCS_FIRST Z12DataAll -> V_BPCS_LATER Z12DataAll -> V_BPCST_FIRST Z12DataAll -> V_BPCST_LATER Z12DataAll ->
  V_TAIL_FIRST Z12DataAll -> V_TAIL_LATER Z12DataAll -> V_HT0 Z12DataAll -> V_HT1 Z12DataAll -> V_HT2 Z12DataAll ->
  V_ZF0 Z12DataAll -> V_ZF1 Z12DataAll -> V_ZF2 Z12DataAll -> V_ZF3 Z12DataAll -> V_ZL0 Z12DataAll -> V_ZL1 Z12DataAll -> V_ZL2 Z12DataAll -> V_ZL3 Z12DataAll ->
  V_ZB00 Z12DataAll -> V_ZB01 Z12DataAll -> V_ZB02 Z12DataAll -> V_ZB10 Z12DataAll -> V_ZB11 Z12DataAll -> V_ZB12 Z12DataAll ->
  V_ZB20 Z12DataAll -> V_ZB21 Z12DataAll -> V_ZB22 Z12DataAll -> V_ZB30 Z12DataAll -> V_ZB31 Z12DataAll -> V_ZB32 Z12DataAll ->
  Statements.plain_halts /\
  (forall image : NativeRunImage, @zero12v_contract_exact_on image RIa BdA (fun _ => True)).
Proof. exact (zero12v_top_of_verdicts Z12DataAll). Qed.
Print Assumptions zero12v_top_concrete.
