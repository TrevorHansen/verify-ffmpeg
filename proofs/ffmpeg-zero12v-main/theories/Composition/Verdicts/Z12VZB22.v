(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.Exp Require Import DrvLRDefs.
Require NativeWorld.Exp.VnEnt.
From NativeWorld.ZERO12V.Composition Require Import Z12WalkDefs ZERO12VZeroedDefs ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DZB22 NativeWorld.VSkel.Z12Data.Z12HZero.
Import ListNotations. Open Scope Z_scope.
From NativeWorld.Exp.CertLazy Require Import LazyVerdict.
Lemma v_zb22 : v_held XS_B NativeWorld.VSkel.Z12Data.Z12DZB22.ZB22 NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH22_P ZK_2 NativeWorld.VSkel.Z12Data.Z12HZero.Z12ZH22_G.
Proof.
  lazy_goal.
  split.
  - intros image fx. vm_cast_no_check (eq_refl true).
  - split.
    + vm_cast_no_check (eq_refl true).
    + apply Nat.leb_le. vm_cast_no_check (eq_refl true).
Qed.
