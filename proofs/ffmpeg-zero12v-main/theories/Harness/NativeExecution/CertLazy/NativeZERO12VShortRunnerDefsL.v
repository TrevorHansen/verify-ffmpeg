(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.VSkel.ZERO12VShortRunnerDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.VSkel.ZERO12VShortRunnerDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeDrvDefsL.

Definition runSL := ltac2:(sibling '(@NativeWorld.VSkel.ZERO12VShortRunnerDefs.runS)
  [('(@NativeWorld.Exp.DrvDefs.anch_eqb), '(@NativeDrvDefsL.anch_eqbL))]).
Lemma runSL_eq : @runSL = @NativeWorld.VSkel.ZERO12VShortRunnerDefs.runS.
Proof. unfold runSL.
  try rewrite NativeDrvDefsL.anch_eqbL_eq.
  reflexivity. Qed.

Definition short_runL := ltac2:(sibling '(@NativeWorld.VSkel.ZERO12VShortRunnerDefs.short_run)
  [('(@NativeWorld.VSkel.ZERO12VShortRunnerDefs.runS), '(@runSL))]).
Lemma short_runL_eq : @short_runL = @NativeWorld.VSkel.ZERO12VShortRunnerDefs.short_run.
Proof. unfold short_runL.
  try rewrite runSL_eq.
  reflexivity. Qed.
