(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Layer A binding.  The only hand-written module of the statement (C) and composition (D) layers' new code that
   names the Linux process model directly.  It re-exports the model's machine configuration and segment types and
   ProofKit's per-pin backend vocabulary (continuation sets, [realizes], allocator ghost state) that the contract
   judgment needs.  A model change that keeps these names and their meaning changes only this file's selection. *)
From LinuxProcessSemantics.LinuxProcessSem Require Export BvBase MemImageType Run.
From ProofKit.Reusable Require Export YK15 YO0i YO0f.
