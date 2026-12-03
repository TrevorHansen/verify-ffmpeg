(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.LinExit. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.LinExit.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require ExtLinL.

Definition lokL := ltac2:(sibling '(@Exp.LinExit.lok)
  [('(@Exp.ExtLin.lin_le), '(@ExtLinL.lin_leL))]).
Lemma lokL_eq : @lokL = @Exp.LinExit.lok.
Proof. unfold lokL.
  try rewrite ExtLinL.lin_leL_eq.
  reflexivity. Qed.

Definition xcond1L := ltac2:(sibling '(@Exp.LinExit.xcond1)
  [('(@Exp.LinExit.lok), '(@lokL))]).
Lemma xcond1L_eq : @xcond1L = @Exp.LinExit.xcond1.
Proof. unfold xcond1L.
  try rewrite lokL_eq.
  reflexivity. Qed.

Definition xcondsL := ltac2:(sibling '(@Exp.LinExit.xconds)
  [('(@Exp.LinExit.xcond1), '(@xcond1L))]).
Lemma xcondsL_eq : @xcondsL = @Exp.LinExit.xconds.
Proof. unfold xcondsL.
  try rewrite xcond1L_eq.
  reflexivity. Qed.
