(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.FoldBytes. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.FoldBytes.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0mL.

Definition fb_absL := ltac2:(sibling '(@Exp.FoldBytes.fb_abs)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma fb_absL_eq : @fb_absL = @Exp.FoldBytes.fb_abs.
Proof. unfold fb_absL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition fb_cell_okL := ltac2:(sibling '(@Exp.FoldBytes.fb_cell_ok)
  []).
Lemma fb_cell_okL_eq : @fb_cell_okL = @Exp.FoldBytes.fb_cell_ok.
Proof. reflexivity. Qed.

Definition fb_checkL := ltac2:(sibling '(@Exp.FoldBytes.fb_check)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.FoldBytes.fb_cell_ok), '(@fb_cell_okL))]).
Lemma fb_checkL_eq : @fb_checkL = @Exp.FoldBytes.fb_check.
Proof. unfold fb_checkL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite fb_cell_okL_eq.
  reflexivity. Qed.

Definition fb_boundL := ltac2:(sibling '(@Exp.FoldBytes.fb_bound)
  [('(@ProofKit.Reusable.YP0m.sv_range), '(@YP0mL.sv_rangeL))]).
Lemma fb_boundL_eq : @fb_boundL = @Exp.FoldBytes.fb_bound.
Proof. unfold fb_boundL.
  try rewrite YP0mL.sv_rangeL_eq.
  reflexivity. Qed.

Definition fold_bytesL := ltac2:(sibling '(@Exp.FoldBytes.fold_bytes)
  [('(@Exp.FoldBytes.fb_abs), '(@fb_absL));
   ('(@Exp.FoldBytes.fb_check), '(@fb_checkL));
   ('(@Exp.FoldBytes.fb_bound), '(@fb_boundL))]).
Lemma fold_bytesL_eq : @fold_bytesL = @Exp.FoldBytes.fold_bytes.
Proof. unfold fold_bytesL.
  try rewrite fb_absL_eq.
  try rewrite fb_checkL_eq.
  try rewrite fb_boundL_eq.
  reflexivity. Qed.
