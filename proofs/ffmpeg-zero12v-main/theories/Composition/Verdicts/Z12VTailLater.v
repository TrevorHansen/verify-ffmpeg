(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
From NativeWorld Require Import NativeRunImage.
From Stdlib Require Import ZArith NArith List Bool.
From NativeWorld.Exp Require Import DrvLRDefs.
Require NativeWorld.Exp.VnEnt.
From NativeWorld.ZERO12V.Composition Require Import Z12WalkDefs ZERO12VZeroedDefs ZERO12VVerdictDefs.
Require NativeWorld.VSkel.Z12Data.Z12DTailLater NativeWorld.VSkel.Z12Data.Z12HTail.
Import ListNotations. Open Scope Z_scope.
From NativeWorld.Exp.CertLazy Require Import LazyVerdict.
Lemma v_tail_later : v_entry XS_E [(NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH0_P, TAIL_K0, NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH0_G); (NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH1_P, TAIL_K1, NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH1_G); (NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH2_P, TAIL_K2, NativeWorld.VSkel.Z12Data.Z12HTail.Z12TailH2_G)] NativeWorld.VSkel.Z12Data.Z12DTailLater.TAIL_LATER (later_startA z12_tail_lo z12_tail_hi z12_pos_cs).
Proof.
  lazy_goal.
  split.
  - intros image fx. vm_cast_no_check (eq_refl true).
  - split.
    + vm_cast_no_check (eq_refl true).
    + apply Nat.leb_le. vm_cast_no_check (eq_refl true).
Qed.
