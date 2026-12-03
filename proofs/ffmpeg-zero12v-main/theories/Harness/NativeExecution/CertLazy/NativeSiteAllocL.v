(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.ZERO12V.Codec.Link.SiteAlloc. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.ZERO12V.Codec.Link.SiteAlloc.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeDrv6S1L NativeSiteZeroL YP06L.

Definition acheckL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteAlloc.acheck)
  [('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zcheck), '(@NativeSiteZeroL.zcheckL));
   ('(@ProofKit.Reusable.YP06.regs_atoms_lt), '(@YP06L.regs_atoms_ltL));
   ('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zstate), '(@NativeSiteZeroL.zstateL));
   ('(@NativeWorld.Exp.Drv6S1.gs_atoms_lt), '(@NativeDrv6S1L.gs_atoms_ltL))]).
Lemma acheckL_eq : @acheckL = @NativeWorld.ZERO12V.Codec.Link.SiteAlloc.acheck.
Proof. unfold acheckL.
  try rewrite NativeSiteZeroL.zcheckL_eq.
  try rewrite YP06L.regs_atoms_ltL_eq.
  try rewrite NativeSiteZeroL.zstateL_eq.
  try rewrite NativeDrv6S1L.gs_atoms_ltL_eq.
  reflexivity. Qed.

Definition arstateL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteAlloc.arstate)
  [('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zstate), '(@NativeSiteZeroL.zstateL))]).
Lemma arstateL_eq : @arstateL = @NativeWorld.ZERO12V.Codec.Link.SiteAlloc.arstate.
Proof. unfold arstateL.
  try rewrite NativeSiteZeroL.zstateL_eq.
  reflexivity. Qed.

Definition aruleL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteAlloc.arule)
  [('(@NativeWorld.ZERO12V.Codec.Link.SiteAlloc.acheck), '(@acheckL));
   ('(@NativeWorld.ZERO12V.Codec.Link.SiteAlloc.arstate), '(@arstateL))]).
Lemma aruleL_eq : @aruleL = @NativeWorld.ZERO12V.Codec.Link.SiteAlloc.arule.
Proof. unfold aruleL.
  try rewrite acheckL_eq.
  try rewrite arstateL_eq.
  reflexivity. Qed.
