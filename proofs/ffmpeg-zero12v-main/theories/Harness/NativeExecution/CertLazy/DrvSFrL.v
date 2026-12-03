(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.DrvSFr. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.DrvSFr.
Set Default Proof Mode "Classic".

Definition bases_ltL := ltac2:(sibling '(@Exp.DrvSFr.bases_lt)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL))]).
Lemma bases_ltL_eq : @bases_ltL = @Exp.DrvSFr.bases_lt.
Proof. unfold bases_ltL.
  try rewrite LazyBody.forallbL_eq.
  reflexivity. Qed.
