(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.StepX. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.StepX.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require AlgnAFL ChunkNormL.

Definition sym_stepXL := ltac2:(sibling '(@Exp.StepX.sym_stepX)
  [('(@Exp.AlgnAF.sym_stepAW), '(@AlgnAFL.sym_stepAWL));
   ('(@Exp.ChunkNorm.norm_ss), '(@ChunkNormL.norm_ssL))]).
Lemma sym_stepXL_eq : @sym_stepXL = @Exp.StepX.sym_stepX.
Proof. unfold sym_stepXL.
  try rewrite AlgnAFL.sym_stepAWL_eq.
  try rewrite ChunkNormL.norm_ssL_eq.
  reflexivity. Qed.
