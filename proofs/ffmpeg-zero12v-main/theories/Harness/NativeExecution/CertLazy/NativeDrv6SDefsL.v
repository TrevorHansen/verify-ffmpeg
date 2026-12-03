(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.Drv6SDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.Drv6SDefs.
Set Default Proof Mode "Classic".

Definition is_zero_rngL := ltac2:(sibling '(@NativeWorld.Exp.Drv6SDefs.is_zero_rng)
  []).
Lemma is_zero_rngL_eq : @is_zero_rngL = @NativeWorld.Exp.Drv6SDefs.is_zero_rng.
Proof. reflexivity. Qed.
