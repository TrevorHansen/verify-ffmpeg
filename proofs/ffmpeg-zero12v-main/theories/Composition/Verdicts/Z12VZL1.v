(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.Exp Require Import DrvLRDefs.
Require NativeWorld.Exp.VnEnt.
From NativeWorld.ZERO12V.Composition Require Import Z12WalkDefs ZERO12VZeroedDefs ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DZL1 NativeWorld.VSkel.Z12Data.Z12HZero.
Import ListNotations. Open Scope Z_scope.
From NativeWorld.Exp.CertLazy Require Import LazyVerdict.
Lemma v_zl1 : v_entry XS_E [(NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH10_P, ZK_0, NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH10_G); (NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH11_P, ZK_1, NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH11_G); (NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH12_P, ZK_2, NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH12_G)] NativeWorld.VSkel.Z12Data.Z12DZL1.ZL1 (later_startA z12_zw_lo z12_zw_hi (z12_zero_conds 1%nat)).
Proof.
  lazy_goal.
  split.
  - intros image fx. vm_cast_no_check (eq_refl true).
  - split.
    + vm_cast_no_check (eq_refl true).
    + apply Nat.leb_le. vm_cast_no_check (eq_refl true).
Qed.
