(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.Exp Require Import DrvLRDefs.
Require NativeWorld.Exp.VnEnt.
From NativeWorld.ZERO12V.Composition Require Import Z12WalkDefs ZERO12VZeroedDefs ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DHT0 NativeWorld.VSkel.Z12Data.Z12HTail.
Import ListNotations. Open Scope Z_scope.
From NativeWorld.Exp.CertLazy Require Import LazyVerdict.
Lemma v_ht0_nest : v_held XS_B NativeWorld.VSkel.Z12Data.Z12DHT0.HT0_NEST NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH0_P TAIL_K0 NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH0_G.
Proof.
  lazy_goal.
  split.
  - intros image fx. vm_cast_no_check (eq_refl true).
  - split.
    + vm_cast_no_check (eq_refl true).
    + apply Nat.leb_le. vm_cast_no_check (eq_refl true).
Qed.
