(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.ExtMem. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.ExtMem.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require ExtLinL LpsDecodeCL StepXL YP09L YP0eL.

Definition predictL := ltac2:(sibling '(@Exp.ExtMem.predict)
  [('(@LinuxProcessSemantics.Riscv.DecodeC.decode_any), '(@LpsDecodeCL.decode_anyL));
   ('(@ProofKit.Reusable.YP0e.s_alu2), '(@YP0eL.s_alu2L))]).
Lemma predictL_eq : @predictL = @Exp.ExtMem.predict.
Proof. unfold predictL.
  try rewrite LpsDecodeCL.decode_anyL_eq.
  try rewrite YP0eL.s_alu2L_eq.
  reflexivity. Qed.

Definition xfindL := ltac2:(sibling '(@Exp.ExtMem.xfind)
  [('(@Exp.ExtLin.lin_le), '(@ExtLinL.lin_leL))]).
Lemma xfindL_eq : @xfindL = @Exp.ExtMem.xfind.
Proof. unfold xfindL.
  try rewrite ExtLinL.lin_leL_eq.
  reflexivity. Qed.

Definition zcovL := ltac2:(sibling '(@Exp.ExtMem.zcov)
  [('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL));
   ('(@Exp.ExtLin.lin_le), '(@ExtLinL.lin_leL))]).
Lemma zcovL_eq : @zcovL = @Exp.ExtMem.zcov.
Proof. unfold zcovL.
  try rewrite LazyBody.existsbL_eq.
  try rewrite ExtLinL.lin_leL_eq.
  reflexivity. Qed.

Definition materializeL := ltac2:(sibling '(@Exp.ExtMem.materialize)
  [('(@Exp.ExtMem.xfind), '(@xfindL));
   ('(@Exp.ExtMem.zcov), '(@zcovL))]).
Lemma materializeL_eq : @materializeL = @Exp.ExtMem.materialize.
Proof. unfold materializeL.
  try rewrite xfindL_eq.
  try rewrite zcovL_eq.
  reflexivity. Qed.

Definition absorb1L := ltac2:(sibling '(@Exp.ExtMem.absorb1)
  [('(@Exp.ExtLin.lin_le), '(@ExtLinL.lin_leL));
   ('(@Exp.ExtMem.zcov), '(@zcovL))]).
Lemma absorb1L_eq : @absorb1L = @Exp.ExtMem.absorb1.
Proof. unfold absorb1L.
  try rewrite ExtLinL.lin_leL_eq.
  try rewrite zcovL_eq.
  reflexivity. Qed.

Definition wzeroL := ltac2:(sibling '(@Exp.ExtMem.wzero)
  [('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL))]).
Lemma wzeroL_eq : @wzeroL = @Exp.ExtMem.wzero.
Proof. unfold wzeroL.
  try rewrite LazyBody.existsbL_eq.
  reflexivity. Qed.

Definition sym_stepEL := ltac2:(sibling '(@Exp.ExtMem.sym_stepE)
  [('(@Exp.ExtMem.predict), '(@predictL));
   ('(@Exp.StepX.sym_stepX), '(@StepXL.sym_stepXL));
   ('(@ProofKit.Reusable.YP09.find_region), '(@YP09L.find_regionL));
   ('(@Exp.ExtMem.materialize), '(@materializeL));
   ('(@Exp.ExtMem.xfind), '(@xfindL));
   ('(@Exp.ExtMem.absorb1), '(@absorb1L));
   ('(@Exp.ExtMem.wzero), '(@wzeroL))]).
Lemma sym_stepEL_eq : @sym_stepEL = @Exp.ExtMem.sym_stepE.
Proof. unfold sym_stepEL.
  try rewrite predictL_eq.
  try rewrite StepXL.sym_stepXL_eq.
  try rewrite YP09L.find_regionL_eq.
  try rewrite materializeL_eq.
  try rewrite xfindL_eq.
  try rewrite absorb1L_eq.
  try rewrite wzeroL_eq.
  reflexivity. Qed.
