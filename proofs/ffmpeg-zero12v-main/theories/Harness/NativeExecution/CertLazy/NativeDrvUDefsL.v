(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvUDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvUDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require EngYL LinExitL LinFML LinStepL NativeDrvLDefsL NativeDrvSDefsL YP0mL.

Definition exit_stateUL := ltac2:(sibling '(@NativeWorld.Exp.DrvUDefs.exit_stateU)
  [('(@Exp.LinExit.xconds), '(@LinExitL.xcondsL))]).
Lemma exit_stateUL_eq : @exit_stateUL = @NativeWorld.Exp.DrvUDefs.exit_stateU.
Proof. unfold exit_stateUL.
  try rewrite LinExitL.xcondsL_eq.
  reflexivity. Qed.

Definition gs_ltL := ltac2:(sibling '(@NativeWorld.Exp.DrvUDefs.gs_lt)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL))]).
Lemma gs_ltL_eq : @gs_ltL = @NativeWorld.Exp.DrvUDefs.gs_lt.
Proof. unfold gs_ltL.
  try rewrite LazyBody.forallbL_eq.
  reflexivity. Qed.

Definition gs_eqbL := ltac2:(sibling '(@NativeWorld.Exp.DrvUDefs.gs_eqb)
  [('(@NativeWorld.Exp.DrvSDefs.all2), '(@NativeDrvSDefsL.all2L));
   ('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma gs_eqbL_eq : @gs_eqbL = @NativeWorld.Exp.DrvUDefs.gs_eqb.
Proof. unfold gs_eqbL.
  try rewrite NativeDrvSDefsL.all2L_eq.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition stepUL := ltac2:(sibling '(@NativeWorld.Exp.DrvUDefs.stepU)
  [('(@Exp.EngY.sym_stepY), '(@EngYL.sym_stepYL));
   ('(@Exp.LinStep.sym_stepL), '(@LinStepL.sym_stepLL))]).
Lemma stepUL_eq : @stepUL = @NativeWorld.Exp.DrvUDefs.stepU.
Proof. unfold stepUL.
  try rewrite EngYL.sym_stepYL_eq.
  try rewrite LinStepL.sym_stepLL_eq.
  reflexivity. Qed.

Definition run_stopsUL := ltac2:(sibling '(@NativeWorld.Exp.DrvUDefs.run_stopsU)
  [('(@NativeWorld.Exp.DrvUDefs.stepU), '(@stepUL))]).
Lemma run_stopsUL_eq : @run_stopsUL = @NativeWorld.Exp.DrvUDefs.run_stopsU.
Proof. unfold run_stopsUL.
  try rewrite stepUL_eq.
  reflexivity. Qed.

Definition meas_bndUL := ltac2:(sibling '(@NativeWorld.Exp.DrvUDefs.meas_bndU)
  [('(@NativeWorld.Exp.DrvLDefs.meas_bnd), '(@NativeDrvLDefsL.meas_bndL));
   ('(@Exp.LinFM.lin_ub), '(@LinFML.lin_ubL));
   ('(@Exp.LinFM.lin_lb), '(@LinFML.lin_lbL))]).
Lemma meas_bndUL_eq : @meas_bndUL = @NativeWorld.Exp.DrvUDefs.meas_bndU.
Proof. unfold meas_bndUL.
  try rewrite NativeDrvLDefsL.meas_bndL_eq.
  try rewrite LinFML.lin_ubL_eq.
  try rewrite LinFML.lin_lbL_eq.
  reflexivity. Qed.
