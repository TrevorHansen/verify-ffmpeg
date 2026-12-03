(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Coverage audit from every statement-root sibling; every checked original is forbidden. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyAudit LazyIndex.
Ltac2 Eval audit (lazy_roots ()) (lazy_originals ()) [].
