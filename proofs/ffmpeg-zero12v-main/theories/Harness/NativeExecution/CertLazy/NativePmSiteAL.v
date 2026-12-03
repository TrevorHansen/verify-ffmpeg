(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.PmSiteA. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.PmSiteA.
Set Default Proof Mode "Classic".

Definition slot_region_avoidL := ltac2:(sibling '(@NativeWorld.Exp.PmSiteA.slot_region_avoid)
  []).
Lemma slot_region_avoidL_eq : @slot_region_avoidL = @NativeWorld.Exp.PmSiteA.slot_region_avoid.
Proof. reflexivity. Qed.

Definition slot_avoid_checkL := ltac2:(sibling '(@NativeWorld.Exp.PmSiteA.slot_avoid_check)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@NativeWorld.Exp.PmSiteA.slot_region_avoid), '(@slot_region_avoidL))]).
Lemma slot_avoid_checkL_eq : @slot_avoid_checkL = @NativeWorld.Exp.PmSiteA.slot_avoid_check.
Proof. unfold slot_avoid_checkL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite slot_region_avoidL_eq.
  reflexivity. Qed.
