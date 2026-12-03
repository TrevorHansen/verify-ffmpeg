(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.ExtD0. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.ExtD0.
Set Default Proof Mode "Classic".

Definition in_shapeL := ltac2:(sibling '(@Exp.ExtD0.in_shape)
  []).
Lemma in_shapeL_eq : @in_shapeL = @Exp.ExtD0.in_shape.
Proof. reflexivity. Qed.

Definition pickL := ltac2:(sibling '(@Exp.ExtD0.pick)
  [('(@Exp.ExtD0.in_shape), '(@in_shapeL))]).
Lemma pickL_eq : @pickL = @Exp.ExtD0.pick.
Proof. unfold pickL.
  try rewrite in_shapeL_eq.
  reflexivity. Qed.

Definition ext_enterL := ltac2:(sibling '(@Exp.ExtD0.ext_enter)
  [('(@Exp.ExtD0.pick), '(@pickL));
   ('(@Exp.ExtD0.in_shape), '(@in_shapeL))]).
Lemma ext_enterL_eq : @ext_enterL = @Exp.ExtD0.ext_enter.
Proof. unfold ext_enterL.
  try rewrite pickL_eq.
  try rewrite in_shapeL_eq.
  reflexivity. Qed.

Definition ext_enterFL := ltac2:(sibling '(@Exp.ExtD0.ext_enterF)
  [('(@Exp.ExtD0.ext_enter), '(@ext_enterL))]).
Lemma ext_enterFL_eq : @ext_enterFL = @Exp.ExtD0.ext_enterF.
Proof. unfold ext_enterFL.
  try rewrite ext_enterL_eq.
  reflexivity. Qed.

Definition xd_shapeL := ltac2:(sibling '(@Exp.ExtD0.xd_shape)
  []).
Lemma xd_shapeL_eq : @xd_shapeL = @Exp.ExtD0.xd_shape.
Proof. reflexivity. Qed.

Definition xd_findL := ltac2:(sibling '(@Exp.ExtD0.xd_find)
  [('(@Exp.ExtD0.xd_shape), '(@xd_shapeL))]).
Lemma xd_findL_eq : @xd_findL = @Exp.ExtD0.xd_find.
Proof. unfold xd_findL.
  try rewrite xd_shapeL_eq.
  reflexivity. Qed.

Definition ext_exitL := ltac2:(sibling '(@Exp.ExtD0.ext_exit)
  [('(@Exp.ExtD0.xd_find), '(@xd_findL))]).
Lemma ext_exitL_eq : @ext_exitL = @Exp.ExtD0.ext_exit.
Proof. unfold ext_exitL.
  try rewrite xd_findL_eq.
  reflexivity. Qed.

Definition ext_posL := ltac2:(sibling '(@Exp.ExtD0.ext_pos)
  [('(@Exp.ExtD0.pick), '(@pickL))]).
Lemma ext_posL_eq : @ext_posL = @Exp.ExtD0.ext_pos.
Proof. unfold ext_posL.
  try rewrite pickL_eq.
  reflexivity. Qed.
