(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.Exp Require Import DrvLRDefs.
Require NativeWorld.Exp.VnEnt.
From NativeWorld.ZERO12V.Composition Require Import Z12WalkDefs ZERO12VZeroedDefs ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DSmFirst NativeWorld.VSkel.Z12Data.Z12HSmall.
Import ListNotations. Open Scope Z_scope.
From NativeWorld.Exp.CertLazy Require Import LazyVerdict.
Lemma v_sm_first : v_short_entry XS_E [(NativeWorld.VSkel.Z12Data.Z12HSmall.Z12SQ_P, SM_KQ, NativeWorld.VSkel.Z12Data.Z12HSmall.Z12SQ_G)] NativeWorld.VSkel.Z12Data.Z12DSmFirst.SM_FIRST (first_startA 0 1024 z12_small_cs).
Proof.
  lazy_goal.
  split.
  - intros image fx. vm_cast_no_check (eq_refl true).
  - split.
    + vm_cast_no_check (eq_refl true).
    + apply Nat.leb_le. vm_cast_no_check (eq_refl true).
Qed.
