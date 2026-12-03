(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvLDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvLDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0mL.

Definition fz_ltL := ltac2:(sibling '(@NativeWorld.Exp.DrvLDefs.fz_lt)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL))]).
Lemma fz_ltL_eq : @fz_ltL = @NativeWorld.Exp.DrvLDefs.fz_lt.
Proof. unfold fz_ltL.
  try rewrite LazyBody.forallbL_eq.
  reflexivity. Qed.

Definition meas_bndL := ltac2:(sibling '(@NativeWorld.Exp.DrvLDefs.meas_bnd)
  [('(@ProofKit.Reusable.YP0m.sv_range), '(@YP0mL.sv_rangeL))]).
Lemma meas_bndL_eq : @meas_bndL = @NativeWorld.Exp.DrvLDefs.meas_bnd.
Proof. unfold meas_bndL.
  try rewrite YP0mL.sv_rangeL_eq.
  reflexivity. Qed.
