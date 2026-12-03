(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.AlgnAF. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.AlgnAF.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require AlgnAL Exp7L LpsDecodeCL.

Definition sym_stepAWL := ltac2:(sibling '(@Exp.AlgnAF.sym_stepAW)
  [('(@Exp.Exp7.sym_stepW), '(@Exp7L.sym_stepWL));
   ('(@LinuxProcessSemantics.Riscv.DecodeC.decode_any), '(@LpsDecodeCL.decode_anyL));
   ('(@Exp.AlgnA.a_op), '(@AlgnAL.a_opL))]).
Lemma sym_stepAWL_eq : @sym_stepAWL = @Exp.AlgnAF.sym_stepAW.
Proof. unfold sym_stepAWL.
  try rewrite Exp7L.sym_stepWL_eq.
  try rewrite LpsDecodeCL.decode_anyL_eq.
  try rewrite AlgnAL.a_opL_eq.
  reflexivity. Qed.
