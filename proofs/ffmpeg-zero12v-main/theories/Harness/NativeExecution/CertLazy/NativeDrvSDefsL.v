(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvSDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvSDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require ExtD0L NativeDrvDefsL.

Definition skel_eqbL := ltac2:(sibling '(@NativeWorld.Exp.DrvSDefs.skel_eqb)
  []).
Lemma skel_eqbL_eq : @skel_eqbL = @NativeWorld.Exp.DrvSDefs.skel_eqb.
Proof. reflexivity. Qed.

Definition skl_eqbL := ltac2:(sibling '(@NativeWorld.Exp.DrvSDefs.skl_eqb)
  [('(@NativeWorld.Exp.DrvSDefs.skel_eqb), '(@skel_eqbL))]).
Lemma skl_eqbL_eq : @skl_eqbL = @NativeWorld.Exp.DrvSDefs.skl_eqb.
Proof. unfold skl_eqbL.
  try rewrite skel_eqbL_eq.
  reflexivity. Qed.

Definition all2L := ltac2:(sibling '(@NativeWorld.Exp.DrvSDefs.all2)
  []).
Lemma all2L_eq : @all2L = @NativeWorld.Exp.DrvSDefs.all2.
Proof. reflexivity. Qed.

Definition exit_okL := ltac2:(sibling '(@NativeWorld.Exp.DrvSDefs.exit_ok)
  [('(@NativeWorld.Exp.DrvDefs.anch_eqb), '(@NativeDrvDefsL.anch_eqbL));
   ('(@NativeWorld.Exp.DrvSDefs.skl_eqb), '(@skl_eqbL))]).
Lemma exit_okL_eq : @exit_okL = @NativeWorld.Exp.DrvSDefs.exit_ok.
Proof. unfold exit_okL.
  try rewrite NativeDrvDefsL.anch_eqbL_eq.
  try rewrite skl_eqbL_eq.
  reflexivity. Qed.

Definition scan_exitL := ltac2:(sibling '(@NativeWorld.Exp.DrvSDefs.scan_exit)
  [('(@Exp.ExtD0.ext_exit), '(@ExtD0L.ext_exitL));
   ('(@Exp.ExtD0.ext_pos), '(@ExtD0L.ext_posL))]).
Lemma scan_exitL_eq : @scan_exitL = @NativeWorld.Exp.DrvSDefs.scan_exit.
Proof. unfold scan_exitL.
  try rewrite ExtD0L.ext_exitL_eq.
  try rewrite ExtD0L.ext_posL_eq.
  reflexivity. Qed.
