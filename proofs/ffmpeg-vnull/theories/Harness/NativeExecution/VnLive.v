From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.DrvBDefs.
Require NativeWorld.Exp.VnC_first.
Require NativeWorld.Exp.VnC_first0.
Require NativeWorld.Exp.VnC_later.
Require NativeWorld.Exp.VnC_later0.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvKG.v (the ANULL run dir's tmp/t) for VNULL's kit: certB_live
   (DrvBDefs) on the certificates of VnC_first / VnC_later / VnC_first0 / VnC_later0, and the bound 17 (DrvKNum's Mg)
   as lemmas. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From ProofKit.Reusable Require Import YK11.
From NativeWorld.Exp Require Import DrvBDefs.
From NativeWorld.Exp Require VnC_first VnC_later VnC_first0 VnC_later0.
Import ListNotations.
Time Eval vm_compute in (certB_live 0 NativeWorld.Exp.VnC_first.FULLP_first, certB_live 0 NativeWorld.Exp.VnC_later.FULLP_later,
  certB_live 0 NativeWorld.Exp.VnC_first0.CZ_first, certB_live 0 NativeWorld.Exp.VnC_later0.CZ_later).
Lemma live_first : (certB_live 0 NativeWorld.Exp.VnC_first.FULLP_first <= 17)%nat. Proof. vm_compute. repeat constructor. Qed.
Lemma live_later : (certB_live 0 NativeWorld.Exp.VnC_later.FULLP_later <= 17)%nat. Proof. vm_compute. repeat constructor. Qed.
Lemma live_first0 : (certB_live 0 NativeWorld.Exp.VnC_first0.CZ_first <= 17)%nat. Proof. vm_compute. repeat constructor. Qed.
Lemma live_later0 : (certB_live 0 NativeWorld.Exp.VnC_later0.CZ_later <= 17)%nat. Proof. vm_compute. repeat constructor. Qed.
Print Assumptions live_first.

End NativeWorldImage.
