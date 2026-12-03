From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.YH00.
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.Lib.Reusable.YN10.
Require NativeWorld.Lib.Reusable.YN19.
Require NativeWorld.Lib.Reusable.YN1n.
Require NativeWorld.Lib.Reusable.YN23.
Require NativeWorld.Lib.Reusable.YN33.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation rea_realloc_null := (@NativeWorld.Exp.ReaTop.rea_realloc_null native_image_ctx) (only parsing).
Local Notation src0_alloc_meta := (@NativeWorld.Lib.Reusable.YN0i.src0_alloc_meta native_image_ctx) (only parsing).
Local Notation src0_alloc_slot := (@NativeWorld.Lib.Reusable.YN10.src0_alloc_slot native_image_ctx) (only parsing).
Local Notation src0_malloc_realizes_of_hyps := (@NativeWorld.Lib.Reusable.YN23.src0_malloc_realizes_of_hyps native_image_ctx) (only parsing).
Local Notation src0_pm16_all := (@NativeWorld.Exp.AlBig4.src0_pm16_all native_image_ctx) (only parsing).
Local Notation tabs_region_ok := (@NativeWorld.Lib.Reusable.YN19.tabs_region_ok native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation tgt_allocator_extra := (@NativeWorld.Lib.ZAllocator.tgt_allocator_extra native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from kit-net-anull's exp/Wire1.v for VNULL's kit: the driver's allocator
   premises AX, TABS, PMRA (posix_memalign at every size, AlBig4.src0_pm16_all) and RN (realloc(NULL, n), the Rea port's
   ReaTop.rea_realloc_null), discharged for the kit's allocator tgt_API (aa_MR tgt_API = MRx src0_msyms). *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YM05 YP09 YP0e.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d YN03 YN2b.
From NativeWorld.Lib.Reusable Require Import YN1n YN19 YN23 YN0i YN10.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01.
From NativeWorld.Lib.Reusable Require Import YN33.
From NativeWorld Require Import YH00.
From NativeWorld Require Import ZImage.
From NativeWorld.Lib Require Import ZAllocator.
From NativeWorld.Exp Require Import AlPre PmPre PmGlue DrvDefs AlBig4.
From Exp Require Import ReaDefs.
From NativeWorld.Exp Require Import ReaTop.
Import ListNotations.
Open Scope Z_scope.

Section w. Context {rc : RunCeil}.
Theorem vnull_AX : AllocExtra B (aa_MR ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc)).
Proof. exact tgt_allocator_extra. Qed.

Theorem vnull_PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B (aa_MR ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc)) PM_ENTRY REPL.
Proof.
intros fx'. apply ((@NativeWorld.Exp.AlBig4.src0_pm16_all native_image_ctx) fx' rc).
exact ((@NativeWorld.Lib.Reusable.YN23.src0_malloc_realizes_of_hyps native_image_ctx) fx' rc ((@NativeWorld.Lib.Reusable.YN0i.src0_alloc_meta native_image_ctx) fx' rc) ((@NativeWorld.Lib.Reusable.YN10.src0_alloc_slot native_image_ctx) fx' rc)).
Qed.

Theorem vnull_TABS : forall {fx : FPState} L A m md E, aa_MR ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) L A m md ->
  chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Proof.
intros fx L A m md E [M _].
destruct (tabs_region_ok E m (mc_statics _ _ _ _ _ M)) as (_ & _ & _ & HF).
exact (Forall_inv HF).
Qed.

Theorem vnull_RN : forall fx' : FPState, @realloc_null_realizes fx' rc B (aa_MR ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc)).
Proof. intros fx'. exact ((@NativeWorld.Exp.ReaTop.rea_realloc_null native_image_ctx) fx' rc). Qed.
End w.
Print Assumptions vnull_AX.
Print Assumptions vnull_PMRA.
Print Assumptions vnull_TABS.
Print Assumptions vnull_RN.

End NativeWorldImage.
