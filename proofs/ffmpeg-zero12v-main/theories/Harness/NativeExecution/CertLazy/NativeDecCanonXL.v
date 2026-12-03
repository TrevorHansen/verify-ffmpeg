(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.Canon.DecCanonX. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.Canon.DecCanonX.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeDecCanonGpL NativeDecCanonL.

Definition DEC_CANONX_GpL := ltac2:(sibling '(@NativeWorld.Exp.Canon.DecCanonX.DEC_CANONX_Gp)
  [('(@NativeWorld.Exp.Canon.DecCanonGp.DEC_CANON_Gp), '(@NativeDecCanonGpL.DEC_CANON_GpL));
   ('(@NativeWorld.Exp.Canon.DecCanon.wchk2), '(@NativeDecCanonL.wchk2L))]).
Lemma DEC_CANONX_GpL_eq : @DEC_CANONX_GpL = @NativeWorld.Exp.Canon.DecCanonX.DEC_CANONX_Gp.
Proof. unfold DEC_CANONX_GpL.
  try rewrite NativeDecCanonGpL.DEC_CANON_GpL_eq.
  try rewrite NativeDecCanonL.wchk2L_eq.
  reflexivity. Qed.
