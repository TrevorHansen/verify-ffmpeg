(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.Exp Require Import DrvLRDefs.
Require NativeWorld.Exp.VnEnt.
From NativeWorld.ZERO12V.Composition Require Import Z12WalkDefs ZERO12VZeroedDefs ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DPosFirst NativeWorld.VSkel.Z12Data.Z12HPos.
Import ListNotations. Open Scope Z_scope.
From NativeWorld.Exp.CertLazy Require Import LazyVerdict.
Lemma v_pos_first : v_entry XS_E [(NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH0_P, POS_K0, NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH0_G); (NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH1_P, POS_K1, NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH1_G); (NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH2_P, POS_K2, NativeWorld.VSkel.Z12Data.Z12HPos.Z12PosH2_G)] NativeWorld.VSkel.Z12Data.Z12DPosFirst.POS_FIRST (first_startA 1025 268435449 z12_pos_cs).
Proof.
  lazy_goal.
  split.
  - intros image fx. vm_cast_no_check (eq_refl true).
  - split.
    + vm_cast_no_check (eq_refl true).
    + apply Nat.leb_le. vm_cast_no_check (eq_refl true).
Qed.
