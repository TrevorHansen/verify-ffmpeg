(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.EngY. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.EngY.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require EngAmoL EngBrL EngChunkL StepXL.

Definition pre_ssL := ltac2:(sibling '(@Exp.EngY.pre_ss)
  [('(@Exp.EngChunk.sym_ss), '(@EngChunkL.sym_ssL));
   ('(@Exp.EngBr.br_pre), '(@EngBrL.br_preL))]).
Lemma pre_ssL_eq : @pre_ssL = @Exp.EngY.pre_ss.
Proof. unfold pre_ssL.
  try rewrite EngChunkL.sym_ssL_eq.
  try rewrite EngBrL.br_preL_eq.
  reflexivity. Qed.

Definition sym_stepYL := ltac2:(sibling '(@Exp.EngY.sym_stepY)
  [('(@Exp.EngAmo.amo_step), '(@EngAmoL.amo_stepL));
   ('(@Exp.StepX.sym_stepX), '(@StepXL.sym_stepXL));
   ('(@Exp.EngY.pre_ss), '(@pre_ssL))]).
Lemma sym_stepYL_eq : @sym_stepYL = @Exp.EngY.sym_stepY.
Proof. unfold sym_stepYL.
  try rewrite EngAmoL.amo_stepL_eq.
  try rewrite StepXL.sym_stepXL_eq.
  try rewrite pre_ssL_eq.
  reflexivity. Qed.
