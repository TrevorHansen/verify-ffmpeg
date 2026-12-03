(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.JoinDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.JoinDefs.
Set Default Proof Mode "Classic".

Definition anch_subL := ltac2:(sibling '(@NativeWorld.Exp.JoinDefs.anch_sub)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL))]).
Lemma anch_subL_eq : @anch_subL = @NativeWorld.Exp.JoinDefs.anch_sub.
Proof. unfold anch_subL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite LazyBody.existsbL_eq.
  reflexivity. Qed.
