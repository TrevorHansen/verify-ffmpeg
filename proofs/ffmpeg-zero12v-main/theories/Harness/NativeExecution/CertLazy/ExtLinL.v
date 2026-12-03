(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.ExtLin. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.ExtLin.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0mL.

Definition cbndL := ltac2:(sibling '(@Exp.ExtLin.cbnd)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma cbndL_eq : @cbndL = @Exp.ExtLin.cbnd.
Proof. unfold cbndL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition vbndL := ltac2:(sibling '(@Exp.ExtLin.vbnd)
  [('(@ProofKit.Reusable.YP0m.sv_range), '(@YP0mL.sv_rangeL));
   ('(@Exp.ExtLin.cbnd), '(@cbndL))]).
Lemma vbndL_eq : @vbndL = @Exp.ExtLin.vbnd.
Proof. unfold vbndL.
  try rewrite YP0mL.sv_rangeL_eq.
  try rewrite cbndL_eq.
  reflexivity. Qed.

Definition ab_sideL := ltac2:(sibling '(@Exp.ExtLin.ab_side)
  [('(@ProofKit.Reusable.YP0m.sv_range), '(@YP0mL.sv_rangeL));
   ('(@Exp.ExtLin.cbnd), '(@cbndL))]).
Lemma ab_sideL_eq : @ab_sideL = @Exp.ExtLin.ab_side.
Proof. unfold ab_sideL.
  try rewrite YP0mL.sv_rangeL_eq.
  try rewrite cbndL_eq.
  reflexivity. Qed.

Definition ab1L := ltac2:(sibling '(@Exp.ExtLin.ab1)
  [('(@Exp.ExtLin.ab_side), '(@ab_sideL))]).
Lemma ab1L_eq : @ab1L = @Exp.ExtLin.ab1.
Proof. unfold ab1L.
  try rewrite ab_sideL_eq.
  reflexivity. Qed.

Definition abndL := ltac2:(sibling '(@Exp.ExtLin.abnd)
  [('(@Exp.ExtLin.vbnd), '(@vbndL));
   ('(@Exp.ExtLin.ab1), '(@ab1L))]).
Lemma abndL_eq : @abndL = @Exp.ExtLin.abnd.
Proof. unfold abndL.
  try rewrite vbndL_eq.
  try rewrite ab1L_eq.
  reflexivity. Qed.

Definition sum_loL := ltac2:(sibling '(@Exp.ExtLin.sum_lo)
  [('(@Exp.ExtLin.abnd), '(@abndL))]).
Lemma sum_loL_eq : @sum_loL = @Exp.ExtLin.sum_lo.
Proof. unfold sum_loL.
  try rewrite abndL_eq.
  reflexivity. Qed.

Definition sum_hiL := ltac2:(sibling '(@Exp.ExtLin.sum_hi)
  [('(@Exp.ExtLin.abnd), '(@abndL))]).
Lemma sum_hiL_eq : @sum_hiL = @Exp.ExtLin.sum_hi.
Proof. unfold sum_hiL.
  try rewrite abndL_eq.
  reflexivity. Qed.

Definition dleL := ltac2:(sibling '(@Exp.ExtLin.dle)
  [('(@Exp.ExtLin.sum_lo), '(@sum_loL));
   ('(@Exp.ExtLin.sum_hi), '(@sum_hiL))]).
Lemma dleL_eq : @dleL = @Exp.ExtLin.dle.
Proof. unfold dleL.
  try rewrite sum_loL_eq.
  try rewrite sum_hiL_eq.
  reflexivity. Qed.

Definition lin_leL := ltac2:(sibling '(@Exp.ExtLin.lin_le)
  [('(@Exp.ExtLin.dle), '(@dleL));
   ('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL))]).
Lemma lin_leL_eq : @lin_leL = @Exp.ExtLin.lin_le.
Proof. unfold lin_leL.
  try rewrite dleL_eq.
  try rewrite LazyBody.existsbL_eq.
  reflexivity. Qed.

Definition rn1L := ltac2:(sibling '(@Exp.ExtLin.rn1)
  [('(@Exp.ExtLin.lin_le), '(@lin_leL))]).
Lemma rn1L_eq : @rn1L = @Exp.ExtLin.rn1.
Proof. unfold rn1L.
  try rewrite lin_leL_eq.
  reflexivity. Qed.

Definition lsub_lL := ltac2:(sibling '(@Exp.ExtLin.lsub_l)
  [('(@Exp.ExtLin.rn1), '(@rn1L))]).
Lemma lsub_lL_eq : @lsub_lL = @Exp.ExtLin.lsub_l.
Proof. unfold lsub_lL.
  try rewrite rn1L_eq.
  reflexivity. Qed.

Definition lsubstL := ltac2:(sibling '(@Exp.ExtLin.lsubst)
  [('(@Exp.ExtLin.lsub_l), '(@lsub_lL))]).
Lemma lsubstL_eq : @lsubstL = @Exp.ExtLin.lsubst.
Proof. unfold lsubstL.
  try rewrite lsub_lL_eq.
  reflexivity. Qed.
