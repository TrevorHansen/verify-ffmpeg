(* Conversion gates only; selected state data lives in Structure. *)
From Stdlib Require Import ZArith List.
Import ListNotations. Open Scope Z_scope.
Require NativeWorld.VSkel.Z12BindingData.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VVerdictDefs ZERO12VVerdictAssembly Z12WalkDefs ZERO12VZeroedDefs.
Require NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.
Require NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.
Require NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.
Require NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.
Require NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.
Require NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.
Require NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.
Require NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.
Require NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB00.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB01.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB02.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB10.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB11.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB12.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB20.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB21.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB22.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB30.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB31.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZB32.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZF0.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZF1.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZF2.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZF3.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZL0.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZL1.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZL2.
Require NativeWorld.VSkel.Z12Exports.Z12X_ZL3.
Require NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.
Definition bind_POS_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.certificate) := eq_refl.
Definition bind_POS_FIRST_P : (first_startA 1025 268435449 z12_pos_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.P) := eq_refl.
Definition bind_POS_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.K) := eq_refl.
Definition bind_POS_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.G) := eq_refl.
Definition bind_POS_FIRST_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P0), POS_K0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G0)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P1), POS_K1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G1)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P2), POS_K2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G2))]) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.targets) := eq_refl.
Definition bind_POS_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_FIRST.stops) := eq_refl.
Definition bind_POS_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.certificate) := eq_refl.
Definition bind_POS_LATER_P : (later_startA 1025 268435449 z12_pos_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.P) := eq_refl.
Definition bind_POS_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.K) := eq_refl.
Definition bind_POS_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.G) := eq_refl.
Definition bind_POS_LATER_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P0), POS_K0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G0)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P1), POS_K1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G1)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P2), POS_K2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G2))]) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.targets) := eq_refl.
Definition bind_POS_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_POS_LATER.stops) := eq_refl.
Definition bind_SM_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.certificate) := eq_refl.
Definition bind_SM_FIRST_P : (first_startA 0 1024 z12_small_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.P) := eq_refl.
Definition bind_SM_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.K) := eq_refl.
Definition bind_SM_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.G) := eq_refl.
Definition bind_SM_FIRST_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_Q), SM_KQ, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_GQ))]) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.targets) := eq_refl.
Definition bind_SM_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_FIRST.stops) := eq_refl.
Definition bind_SM_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.certificate) := eq_refl.
Definition bind_SM_LATER_P : (later_startA 0 1024 z12_small_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.P) := eq_refl.
Definition bind_SM_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.K) := eq_refl.
Definition bind_SM_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.G) := eq_refl.
Definition bind_SM_LATER_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_Q), SM_KQ, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_GQ))]) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.targets) := eq_refl.
Definition bind_SM_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_LATER.stops) := eq_refl.
Definition bind_EM_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(EM_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.certificate) := eq_refl.
Definition bind_EM_FIRST_P : (NativeWorld.Exp.VnEnt.v_first0) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.P) := eq_refl.
Definition bind_EM_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.K) := eq_refl.
Definition bind_EM_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.G) := eq_refl.
Definition bind_EM_FIRST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.targets) := eq_refl.
Definition bind_EM_FIRST_stops : (XS_0) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_FIRST.stops) := eq_refl.
Definition bind_EM_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(EM_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.certificate) := eq_refl.
Definition bind_EM_LATER_P : (NativeWorld.Exp.VnEnt.v_later0) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.P) := eq_refl.
Definition bind_EM_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.K) := eq_refl.
Definition bind_EM_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.G) := eq_refl.
Definition bind_EM_LATER_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.targets) := eq_refl.
Definition bind_EM_LATER_stops : (XS_0) = (NativeWorld.VSkel.Z12Exports.Z12X_EM_LATER.stops) := eq_refl.
Definition bind_DIMS_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(DIMS_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.certificate) := eq_refl.
Definition bind_DIMS_FIRST_P : (first_startA 1025 268435449 z12_dims_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.P) := eq_refl.
Definition bind_DIMS_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.K) := eq_refl.
Definition bind_DIMS_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.G) := eq_refl.
Definition bind_DIMS_FIRST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.targets) := eq_refl.
Definition bind_DIMS_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_FIRST.stops) := eq_refl.
Definition bind_DIMS_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(DIMS_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.certificate) := eq_refl.
Definition bind_DIMS_LATER_P : (later_startA 1025 268435449 z12_dims_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.P) := eq_refl.
Definition bind_DIMS_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.K) := eq_refl.
Definition bind_DIMS_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.G) := eq_refl.
Definition bind_DIMS_LATER_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.targets) := eq_refl.
Definition bind_DIMS_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMS_LATER.stops) := eq_refl.
Definition bind_DIMST_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(DIMST_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.certificate) := eq_refl.
Definition bind_DIMST_FIRST_P : (first_startA z12_tail_lo z12_tail_hi z12_dims_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.P) := eq_refl.
Definition bind_DIMST_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.K) := eq_refl.
Definition bind_DIMST_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.G) := eq_refl.
Definition bind_DIMST_FIRST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.targets) := eq_refl.
Definition bind_DIMST_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_FIRST.stops) := eq_refl.
Definition bind_DIMST_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(DIMST_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.certificate) := eq_refl.
Definition bind_DIMST_LATER_P : (later_startA z12_tail_lo z12_tail_hi z12_dims_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.P) := eq_refl.
Definition bind_DIMST_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.K) := eq_refl.
Definition bind_DIMST_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.G) := eq_refl.
Definition bind_DIMST_LATER_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.targets) := eq_refl.
Definition bind_DIMST_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_DIMST_LATER.stops) := eq_refl.
Definition bind_BPCS_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(BPCS_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.certificate) := eq_refl.
Definition bind_BPCS_FIRST_P : (first_startA 1025 268435449 z12_bpcs_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.P) := eq_refl.
Definition bind_BPCS_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.K) := eq_refl.
Definition bind_BPCS_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.G) := eq_refl.
Definition bind_BPCS_FIRST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.targets) := eq_refl.
Definition bind_BPCS_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_FIRST.stops) := eq_refl.
Definition bind_BPCS_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(BPCS_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.certificate) := eq_refl.
Definition bind_BPCS_LATER_P : (later_startA 1025 268435449 z12_bpcs_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.P) := eq_refl.
Definition bind_BPCS_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.K) := eq_refl.
Definition bind_BPCS_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.G) := eq_refl.
Definition bind_BPCS_LATER_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.targets) := eq_refl.
Definition bind_BPCS_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCS_LATER.stops) := eq_refl.
Definition bind_BPCST_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(BPCST_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.certificate) := eq_refl.
Definition bind_BPCST_FIRST_P : (first_startA z12_tail_lo z12_tail_hi z12_bpcs_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.P) := eq_refl.
Definition bind_BPCST_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.K) := eq_refl.
Definition bind_BPCST_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.G) := eq_refl.
Definition bind_BPCST_FIRST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.targets) := eq_refl.
Definition bind_BPCST_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_FIRST.stops) := eq_refl.
Definition bind_BPCST_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(BPCST_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.certificate) := eq_refl.
Definition bind_BPCST_LATER_P : (later_startA z12_tail_lo z12_tail_hi z12_bpcs_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.P) := eq_refl.
Definition bind_BPCST_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.K) := eq_refl.
Definition bind_BPCST_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.G) := eq_refl.
Definition bind_BPCST_LATER_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.targets) := eq_refl.
Definition bind_BPCST_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_BPCST_LATER.stops) := eq_refl.
Definition bind_TAIL_FIRST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_FIRST)) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.certificate) := eq_refl.
Definition bind_TAIL_FIRST_P : (first_startA z12_tail_lo z12_tail_hi z12_pos_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.P) := eq_refl.
Definition bind_TAIL_FIRST_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.K) := eq_refl.
Definition bind_TAIL_FIRST_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.G) := eq_refl.
Definition bind_TAIL_FIRST_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P0), TAIL_K0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G0)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P1), TAIL_K1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G1)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P2), TAIL_K2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G2))]) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.targets) := eq_refl.
Definition bind_TAIL_FIRST_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_FIRST.stops) := eq_refl.
Definition bind_TAIL_LATER_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_LATER)) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.certificate) := eq_refl.
Definition bind_TAIL_LATER_P : (later_startA z12_tail_lo z12_tail_hi z12_pos_cs) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.P) := eq_refl.
Definition bind_TAIL_LATER_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.K) := eq_refl.
Definition bind_TAIL_LATER_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.G) := eq_refl.
Definition bind_TAIL_LATER_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P0), TAIL_K0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G0)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P1), TAIL_K1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G1)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P2), TAIL_K2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G2))]) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.targets) := eq_refl.
Definition bind_TAIL_LATER_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_TAIL_LATER.stops) := eq_refl.
Definition bind_ZF0_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZF0)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF0.certificate) := eq_refl.
Definition bind_ZF0_P : (first_startA z12_zw_lo z12_zw_hi (z12_zero_conds 0%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF0.P) := eq_refl.
Definition bind_ZF0_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF0.K) := eq_refl.
Definition bind_ZF0_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF0.G) := eq_refl.
Definition bind_ZF0_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP00), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG00)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP01), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG01)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP02), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG02))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF0.targets) := eq_refl.
Definition bind_ZF0_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF0.stops) := eq_refl.
Definition bind_ZF1_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZF1)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF1.certificate) := eq_refl.
Definition bind_ZF1_P : (first_startA z12_zw_lo z12_zw_hi (z12_zero_conds 1%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF1.P) := eq_refl.
Definition bind_ZF1_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF1.K) := eq_refl.
Definition bind_ZF1_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF1.G) := eq_refl.
Definition bind_ZF1_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP10), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG10)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP11), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG11)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP12), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG12))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF1.targets) := eq_refl.
Definition bind_ZF1_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF1.stops) := eq_refl.
Definition bind_ZF2_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZF2)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF2.certificate) := eq_refl.
Definition bind_ZF2_P : (first_startA z12_zw_lo z12_zw_hi (z12_zero_conds 2%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF2.P) := eq_refl.
Definition bind_ZF2_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF2.K) := eq_refl.
Definition bind_ZF2_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF2.G) := eq_refl.
Definition bind_ZF2_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP20), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG20)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP21), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG21)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP22), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG22))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF2.targets) := eq_refl.
Definition bind_ZF2_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF2.stops) := eq_refl.
Definition bind_ZF3_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZF3)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF3.certificate) := eq_refl.
Definition bind_ZF3_P : (first_startA z12_zw_lo z12_zw_hi (z12_zero_conds 3%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF3.P) := eq_refl.
Definition bind_ZF3_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF3.K) := eq_refl.
Definition bind_ZF3_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF3.G) := eq_refl.
Definition bind_ZF3_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP30), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG30)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP31), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG31)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP32), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG32))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF3.targets) := eq_refl.
Definition bind_ZF3_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZF3.stops) := eq_refl.
Definition bind_ZL0_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZL0)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL0.certificate) := eq_refl.
Definition bind_ZL0_P : (later_startA z12_zw_lo z12_zw_hi (z12_zero_conds 0%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL0.P) := eq_refl.
Definition bind_ZL0_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL0.K) := eq_refl.
Definition bind_ZL0_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL0.G) := eq_refl.
Definition bind_ZL0_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP00), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG00)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP01), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG01)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP02), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG02))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL0.targets) := eq_refl.
Definition bind_ZL0_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL0.stops) := eq_refl.
Definition bind_ZL1_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZL1)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL1.certificate) := eq_refl.
Definition bind_ZL1_P : (later_startA z12_zw_lo z12_zw_hi (z12_zero_conds 1%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL1.P) := eq_refl.
Definition bind_ZL1_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL1.K) := eq_refl.
Definition bind_ZL1_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL1.G) := eq_refl.
Definition bind_ZL1_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP10), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG10)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP11), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG11)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP12), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG12))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL1.targets) := eq_refl.
Definition bind_ZL1_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL1.stops) := eq_refl.
Definition bind_ZL2_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZL2)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL2.certificate) := eq_refl.
Definition bind_ZL2_P : (later_startA z12_zw_lo z12_zw_hi (z12_zero_conds 2%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL2.P) := eq_refl.
Definition bind_ZL2_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL2.K) := eq_refl.
Definition bind_ZL2_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL2.G) := eq_refl.
Definition bind_ZL2_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP20), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG20)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP21), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG21)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP22), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG22))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL2.targets) := eq_refl.
Definition bind_ZL2_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL2.stops) := eq_refl.
Definition bind_ZL3_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZL3)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL3.certificate) := eq_refl.
Definition bind_ZL3_P : (later_startA z12_zw_lo z12_zw_hi (z12_zero_conds 3%nat)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL3.P) := eq_refl.
Definition bind_ZL3_K : (NativeWorld.Exp.DrvGen.K0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL3.K) := eq_refl.
Definition bind_ZL3_G : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL3.G) := eq_refl.
Definition bind_ZL3_targets : ([(NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP30), ZK_0, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG30)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP31), ZK_1, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG31)); (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP32), ZK_2, NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG32))]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL3.targets) := eq_refl.
Definition bind_ZL3_stops : (XS_E) = (NativeWorld.VSkel.Z12Exports.Z12X_ZL3.stops) := eq_refl.
Definition bind_SM_BODY_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_BODY)) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.certificate) := eq_refl.
Definition bind_SM_BODY_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_Q)) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.P) := eq_refl.
Definition bind_SM_BODY_K : (SM_KQ) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.K) := eq_refl.
Definition bind_SM_BODY_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_GQ)) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.G) := eq_refl.
Definition bind_SM_BODY_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.targets) := eq_refl.
Definition bind_SM_BODY_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_SM_BODY.stops) := eq_refl.
Definition bind_SM_BODY_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_Q)) = (NativeWorld.VSkel.Z12BindingData.selected_SM_BODY_P) := eq_refl.
Definition bind_SM_BODY_selected_K : (SM_KQ) = (NativeWorld.VSkel.Z12BindingData.selected_SM_BODY_K) := eq_refl.
Definition bind_SM_BODY_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(SM_GQ)) = (NativeWorld.VSkel.Z12BindingData.selected_SM_BODY_G) := eq_refl.
Definition bind_HL0_NEST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(HL0_NEST)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.certificate) := eq_refl.
Definition bind_HL0_NEST_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P0)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.P) := eq_refl.
Definition bind_HL0_NEST_K : (POS_K0) = (NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.K) := eq_refl.
Definition bind_HL0_NEST_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G0)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.G) := eq_refl.
Definition bind_HL0_NEST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.targets) := eq_refl.
Definition bind_HL0_NEST_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_HL0_NEST.stops) := eq_refl.
Definition bind_HL0_NEST_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P0)) = (NativeWorld.VSkel.Z12BindingData.selected_HL0_NEST_P) := eq_refl.
Definition bind_HL0_NEST_selected_K : (POS_K0) = (NativeWorld.VSkel.Z12BindingData.selected_HL0_NEST_K) := eq_refl.
Definition bind_HL0_NEST_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G0)) = (NativeWorld.VSkel.Z12BindingData.selected_HL0_NEST_G) := eq_refl.
Definition bind_HL1_NEST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(HL1_NEST)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.certificate) := eq_refl.
Definition bind_HL1_NEST_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P1)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.P) := eq_refl.
Definition bind_HL1_NEST_K : (POS_K1) = (NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.K) := eq_refl.
Definition bind_HL1_NEST_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G1)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.G) := eq_refl.
Definition bind_HL1_NEST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.targets) := eq_refl.
Definition bind_HL1_NEST_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_HL1_NEST.stops) := eq_refl.
Definition bind_HL1_NEST_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P1)) = (NativeWorld.VSkel.Z12BindingData.selected_HL1_NEST_P) := eq_refl.
Definition bind_HL1_NEST_selected_K : (POS_K1) = (NativeWorld.VSkel.Z12BindingData.selected_HL1_NEST_K) := eq_refl.
Definition bind_HL1_NEST_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G1)) = (NativeWorld.VSkel.Z12BindingData.selected_HL1_NEST_G) := eq_refl.
Definition bind_HL2_NEST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(HL2_NEST)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.certificate) := eq_refl.
Definition bind_HL2_NEST_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P2)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.P) := eq_refl.
Definition bind_HL2_NEST_K : (POS_K2) = (NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.K) := eq_refl.
Definition bind_HL2_NEST_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G2)) = (NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.G) := eq_refl.
Definition bind_HL2_NEST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.targets) := eq_refl.
Definition bind_HL2_NEST_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_HL2_NEST.stops) := eq_refl.
Definition bind_HL2_NEST_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_P2)) = (NativeWorld.VSkel.Z12BindingData.selected_HL2_NEST_P) := eq_refl.
Definition bind_HL2_NEST_selected_K : (POS_K2) = (NativeWorld.VSkel.Z12BindingData.selected_HL2_NEST_K) := eq_refl.
Definition bind_HL2_NEST_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(POS_G2)) = (NativeWorld.VSkel.Z12BindingData.selected_HL2_NEST_G) := eq_refl.
Definition bind_HT0_NEST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(HT0_NEST)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.certificate) := eq_refl.
Definition bind_HT0_NEST_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P0)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.P) := eq_refl.
Definition bind_HT0_NEST_K : (TAIL_K0) = (NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.K) := eq_refl.
Definition bind_HT0_NEST_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G0)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.G) := eq_refl.
Definition bind_HT0_NEST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.targets) := eq_refl.
Definition bind_HT0_NEST_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_HT0_NEST.stops) := eq_refl.
Definition bind_HT0_NEST_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P0)) = (NativeWorld.VSkel.Z12BindingData.selected_HT0_NEST_P) := eq_refl.
Definition bind_HT0_NEST_selected_K : (TAIL_K0) = (NativeWorld.VSkel.Z12BindingData.selected_HT0_NEST_K) := eq_refl.
Definition bind_HT0_NEST_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G0)) = (NativeWorld.VSkel.Z12BindingData.selected_HT0_NEST_G) := eq_refl.
Definition bind_HT1_NEST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(HT1_NEST)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.certificate) := eq_refl.
Definition bind_HT1_NEST_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P1)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.P) := eq_refl.
Definition bind_HT1_NEST_K : (TAIL_K1) = (NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.K) := eq_refl.
Definition bind_HT1_NEST_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G1)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.G) := eq_refl.
Definition bind_HT1_NEST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.targets) := eq_refl.
Definition bind_HT1_NEST_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_HT1_NEST.stops) := eq_refl.
Definition bind_HT1_NEST_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P1)) = (NativeWorld.VSkel.Z12BindingData.selected_HT1_NEST_P) := eq_refl.
Definition bind_HT1_NEST_selected_K : (TAIL_K1) = (NativeWorld.VSkel.Z12BindingData.selected_HT1_NEST_K) := eq_refl.
Definition bind_HT1_NEST_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G1)) = (NativeWorld.VSkel.Z12BindingData.selected_HT1_NEST_G) := eq_refl.
Definition bind_HT2_NEST_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(HT2_NEST)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.certificate) := eq_refl.
Definition bind_HT2_NEST_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P2)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.P) := eq_refl.
Definition bind_HT2_NEST_K : (TAIL_K2) = (NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.K) := eq_refl.
Definition bind_HT2_NEST_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G2)) = (NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.G) := eq_refl.
Definition bind_HT2_NEST_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.targets) := eq_refl.
Definition bind_HT2_NEST_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_HT2_NEST.stops) := eq_refl.
Definition bind_HT2_NEST_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_P2)) = (NativeWorld.VSkel.Z12BindingData.selected_HT2_NEST_P) := eq_refl.
Definition bind_HT2_NEST_selected_K : (TAIL_K2) = (NativeWorld.VSkel.Z12BindingData.selected_HT2_NEST_K) := eq_refl.
Definition bind_HT2_NEST_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(TAIL_G2)) = (NativeWorld.VSkel.Z12BindingData.selected_HT2_NEST_G) := eq_refl.
Definition bind_ZB00_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB00)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB00.certificate) := eq_refl.
Definition bind_ZB00_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP00)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB00.P) := eq_refl.
Definition bind_ZB00_K : (ZK_0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB00.K) := eq_refl.
Definition bind_ZB00_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG00)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB00.G) := eq_refl.
Definition bind_ZB00_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB00.targets) := eq_refl.
Definition bind_ZB00_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB00.stops) := eq_refl.
Definition bind_ZB00_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP00)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB00_P) := eq_refl.
Definition bind_ZB00_selected_K : (ZK_0) = (NativeWorld.VSkel.Z12BindingData.selected_ZB00_K) := eq_refl.
Definition bind_ZB00_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG00)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB00_G) := eq_refl.
Definition bind_ZB01_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB01)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB01.certificate) := eq_refl.
Definition bind_ZB01_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP01)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB01.P) := eq_refl.
Definition bind_ZB01_K : (ZK_1) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB01.K) := eq_refl.
Definition bind_ZB01_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG01)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB01.G) := eq_refl.
Definition bind_ZB01_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB01.targets) := eq_refl.
Definition bind_ZB01_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB01.stops) := eq_refl.
Definition bind_ZB01_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP01)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB01_P) := eq_refl.
Definition bind_ZB01_selected_K : (ZK_1) = (NativeWorld.VSkel.Z12BindingData.selected_ZB01_K) := eq_refl.
Definition bind_ZB01_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG01)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB01_G) := eq_refl.
Definition bind_ZB02_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB02)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB02.certificate) := eq_refl.
Definition bind_ZB02_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP02)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB02.P) := eq_refl.
Definition bind_ZB02_K : (ZK_2) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB02.K) := eq_refl.
Definition bind_ZB02_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG02)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB02.G) := eq_refl.
Definition bind_ZB02_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB02.targets) := eq_refl.
Definition bind_ZB02_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB02.stops) := eq_refl.
Definition bind_ZB02_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP02)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB02_P) := eq_refl.
Definition bind_ZB02_selected_K : (ZK_2) = (NativeWorld.VSkel.Z12BindingData.selected_ZB02_K) := eq_refl.
Definition bind_ZB02_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG02)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB02_G) := eq_refl.
Definition bind_ZB10_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB10)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB10.certificate) := eq_refl.
Definition bind_ZB10_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP10)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB10.P) := eq_refl.
Definition bind_ZB10_K : (ZK_0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB10.K) := eq_refl.
Definition bind_ZB10_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG10)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB10.G) := eq_refl.
Definition bind_ZB10_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB10.targets) := eq_refl.
Definition bind_ZB10_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB10.stops) := eq_refl.
Definition bind_ZB10_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP10)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB10_P) := eq_refl.
Definition bind_ZB10_selected_K : (ZK_0) = (NativeWorld.VSkel.Z12BindingData.selected_ZB10_K) := eq_refl.
Definition bind_ZB10_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG10)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB10_G) := eq_refl.
Definition bind_ZB11_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB11)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB11.certificate) := eq_refl.
Definition bind_ZB11_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP11)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB11.P) := eq_refl.
Definition bind_ZB11_K : (ZK_1) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB11.K) := eq_refl.
Definition bind_ZB11_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG11)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB11.G) := eq_refl.
Definition bind_ZB11_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB11.targets) := eq_refl.
Definition bind_ZB11_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB11.stops) := eq_refl.
Definition bind_ZB11_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP11)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB11_P) := eq_refl.
Definition bind_ZB11_selected_K : (ZK_1) = (NativeWorld.VSkel.Z12BindingData.selected_ZB11_K) := eq_refl.
Definition bind_ZB11_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG11)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB11_G) := eq_refl.
Definition bind_ZB12_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB12)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB12.certificate) := eq_refl.
Definition bind_ZB12_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP12)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB12.P) := eq_refl.
Definition bind_ZB12_K : (ZK_2) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB12.K) := eq_refl.
Definition bind_ZB12_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG12)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB12.G) := eq_refl.
Definition bind_ZB12_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB12.targets) := eq_refl.
Definition bind_ZB12_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB12.stops) := eq_refl.
Definition bind_ZB12_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP12)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB12_P) := eq_refl.
Definition bind_ZB12_selected_K : (ZK_2) = (NativeWorld.VSkel.Z12BindingData.selected_ZB12_K) := eq_refl.
Definition bind_ZB12_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG12)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB12_G) := eq_refl.
Definition bind_ZB20_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB20)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB20.certificate) := eq_refl.
Definition bind_ZB20_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP20)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB20.P) := eq_refl.
Definition bind_ZB20_K : (ZK_0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB20.K) := eq_refl.
Definition bind_ZB20_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG20)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB20.G) := eq_refl.
Definition bind_ZB20_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB20.targets) := eq_refl.
Definition bind_ZB20_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB20.stops) := eq_refl.
Definition bind_ZB20_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP20)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB20_P) := eq_refl.
Definition bind_ZB20_selected_K : (ZK_0) = (NativeWorld.VSkel.Z12BindingData.selected_ZB20_K) := eq_refl.
Definition bind_ZB20_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG20)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB20_G) := eq_refl.
Definition bind_ZB21_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB21)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB21.certificate) := eq_refl.
Definition bind_ZB21_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP21)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB21.P) := eq_refl.
Definition bind_ZB21_K : (ZK_1) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB21.K) := eq_refl.
Definition bind_ZB21_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG21)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB21.G) := eq_refl.
Definition bind_ZB21_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB21.targets) := eq_refl.
Definition bind_ZB21_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB21.stops) := eq_refl.
Definition bind_ZB21_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP21)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB21_P) := eq_refl.
Definition bind_ZB21_selected_K : (ZK_1) = (NativeWorld.VSkel.Z12BindingData.selected_ZB21_K) := eq_refl.
Definition bind_ZB21_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG21)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB21_G) := eq_refl.
Definition bind_ZB22_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB22)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB22.certificate) := eq_refl.
Definition bind_ZB22_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP22)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB22.P) := eq_refl.
Definition bind_ZB22_K : (ZK_2) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB22.K) := eq_refl.
Definition bind_ZB22_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG22)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB22.G) := eq_refl.
Definition bind_ZB22_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB22.targets) := eq_refl.
Definition bind_ZB22_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB22.stops) := eq_refl.
Definition bind_ZB22_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP22)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB22_P) := eq_refl.
Definition bind_ZB22_selected_K : (ZK_2) = (NativeWorld.VSkel.Z12BindingData.selected_ZB22_K) := eq_refl.
Definition bind_ZB22_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG22)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB22_G) := eq_refl.
Definition bind_ZB30_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB30)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB30.certificate) := eq_refl.
Definition bind_ZB30_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP30)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB30.P) := eq_refl.
Definition bind_ZB30_K : (ZK_0) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB30.K) := eq_refl.
Definition bind_ZB30_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG30)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB30.G) := eq_refl.
Definition bind_ZB30_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB30.targets) := eq_refl.
Definition bind_ZB30_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB30.stops) := eq_refl.
Definition bind_ZB30_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP30)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB30_P) := eq_refl.
Definition bind_ZB30_selected_K : (ZK_0) = (NativeWorld.VSkel.Z12BindingData.selected_ZB30_K) := eq_refl.
Definition bind_ZB30_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG30)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB30_G) := eq_refl.
Definition bind_ZB31_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB31)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB31.certificate) := eq_refl.
Definition bind_ZB31_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP31)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB31.P) := eq_refl.
Definition bind_ZB31_K : (ZK_1) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB31.K) := eq_refl.
Definition bind_ZB31_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG31)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB31.G) := eq_refl.
Definition bind_ZB31_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB31.targets) := eq_refl.
Definition bind_ZB31_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB31.stops) := eq_refl.
Definition bind_ZB31_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP31)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB31_P) := eq_refl.
Definition bind_ZB31_selected_K : (ZK_1) = (NativeWorld.VSkel.Z12BindingData.selected_ZB31_K) := eq_refl.
Definition bind_ZB31_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG31)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB31_G) := eq_refl.
Definition bind_ZB32_certificate : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZB32)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB32.certificate) := eq_refl.
Definition bind_ZB32_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP32)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB32.P) := eq_refl.
Definition bind_ZB32_K : (ZK_2) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB32.K) := eq_refl.
Definition bind_ZB32_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG32)) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB32.G) := eq_refl.
Definition bind_ZB32_targets : ([]) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB32.targets) := eq_refl.
Definition bind_ZB32_stops : (XS_B) = (NativeWorld.VSkel.Z12Exports.Z12X_ZB32.stops) := eq_refl.
Definition bind_ZB32_selected_P : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZP32)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB32_P) := eq_refl.
Definition bind_ZB32_selected_K : (ZK_2) = (NativeWorld.VSkel.Z12BindingData.selected_ZB32_K) := eq_refl.
Definition bind_ZB32_selected_G : (NativeWorld.ZERO12V.Composition.Verdicts.Z12DataAll.Z12DataAll.(ZG32)) = (NativeWorld.VSkel.Z12BindingData.selected_ZB32_G) := eq_refl.
