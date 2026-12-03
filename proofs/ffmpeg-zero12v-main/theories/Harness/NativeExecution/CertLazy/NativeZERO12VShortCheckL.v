(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.VSkel.ZERO12VShortCheck. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.VSkel.ZERO12VShortCheck.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeZERO12VShortRunnerDefsL NativeDrvJCDefsL NativeDrvUDefsL DrvUL GhostRenL.

Definition short_okL := ltac2:(sibling '(@NativeWorld.VSkel.ZERO12VShortCheck.short_ok)
  [('(@NativeWorld.Exp.DrvU.driveU_ok), '(@DrvUL.driveUL_ok));
   ('(@NativeWorld.Exp.GhostRen.goto_chkR), '(@GhostRenL.goto_chkRL));
   ('(@NativeWorld.Exp.DrvJCDefs.call_chk), '(@NativeDrvJCDefsL.call_chkL));
   ('(@NativeWorld.VSkel.ZERO12VShortRunnerDefs.short_run), '(@NativeZERO12VShortRunnerDefsL.short_runL));
   ('(@NativeWorld.Exp.DrvUDefs.run_stopsU), '(@NativeDrvUDefsL.run_stopsUL))]).
Lemma short_okL_eq : @short_okL = @NativeWorld.VSkel.ZERO12VShortCheck.short_ok.
Proof. unfold short_okL.
  try rewrite DrvUL.driveUL_ok_eq.
  try rewrite GhostRenL.goto_chkRL_eq.
  try rewrite NativeDrvJCDefsL.call_chkL_eq.
  try rewrite NativeZERO12VShortRunnerDefsL.short_runL_eq.
  try rewrite NativeDrvUDefsL.run_stopsUL_eq.
  reflexivity. Qed.
