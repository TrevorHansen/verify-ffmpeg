(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Negative control: the same audit from the ORIGINAL statement roots, nothing forbidden: reports every strict use on the strict path. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyAudit LazyIndex.
Ltac2 Eval audit (strict_roots ()) [] [].
