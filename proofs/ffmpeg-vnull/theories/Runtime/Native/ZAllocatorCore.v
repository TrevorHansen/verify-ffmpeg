From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.Lib.Reusable.YN0w.
Require NativeWorld.Lib.Reusable.YN0x.
Require NativeWorld.Lib.Reusable.YN10.
Require NativeWorld.Lib.Reusable.YN23.
Require NativeWorld.Lib.Reusable.YN33.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation MRx_AllocExtra := (@NativeWorld.Lib.Reusable.YN33.MRx_AllocExtra native_image_ctx) (only parsing).
Local Notation src0_API := (@NativeWorld.Lib.Reusable.YN33.src0_API native_image_ctx) (only parsing).
Local Notation src0_alloc_meta := (@NativeWorld.Lib.Reusable.YN0i.src0_alloc_meta native_image_ctx) (only parsing).
Local Notation src0_alloc_slot := (@NativeWorld.Lib.Reusable.YN10.src0_alloc_slot native_image_ctx) (only parsing).
Local Notation src0_malloc_small := (@NativeWorld.Lib.Reusable.YN23.src0_malloc_small native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation src0_ntA := (@NativeWorld.Lib.Reusable.YN0x.src0_ntA native_image_ctx) (only parsing).
(* Concrete native allocator independent of final statement composition. *)
(* Copyright 2026 Anthropic PBC *)
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Theorem Labs, 2026-10: ported to the binaries of release 2026.10.0 and LPS 2afba80c; the theorem statements are restated in the form this release states them. *)
(* Modified by Rares Buhai, 2026-10: written for zlib/checksum_fuzzer on the frame of the cgif proof's library; 5 of its 29 lines of code, among them its imports, match lines of proofs/cgif/cgif_rgb_fuzzer/lib/YCfw.v up to module paths and module names, and the rest is new. *)
(* Modified by Trevor Hansen, 2026-11: copied from projects/zlib/checksum_fuzzer/proofs/lib/ZAllocator.v for ffmpeg_AV_CODEC_ID_ADPCM_IMA_WAV_fuzzer, with its module paths changed; zlib_ renamed adpcm_, and the contract of zlib's checksum harness replaced by this fuzz target's (adpcm_harness_contract). *)
(* Modified by Trevor Hansen, 2026-11: copied from projects/ffmpeg/ffmpeg_AV_CODEC_ID_ADPCM_IMA_WAV_fuzzer/proofs/lib/ZAllocator.v for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer, with its module paths changed, and the glue names that carried the source's name (adpcm_ prefix) made generic (tgt_ prefix). *)
(* Modified by Trevor Hansen, 2026-11: the harness contract also stated with a harness-state invariant HI (tgt_harness_contract_h), and the whole-program theorem over it (plain_halts_from_harness_h; its instance with HI := True, plain_halts_from_harness_h_true; and the old contract through it, plain_halts_from_harness_old). *)
(* Modified by Trevor Hansen, 2026-11: the harness's lib_shape is ANULL's (ZShape.anull_shape: room for and a bound after 5 small allocations per call) in place of the checksum harness's. *)
(** Allocator composition adapted from the pinned cgif YZ04 proof, using the
    separately rechecked zlib-specific routine certificates. *)
From Stdlib Require Import ZArith List.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType.
From ProofKit.Reusable Require Import YK11 YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d.
From NativeWorld Require Import YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01.
From NativeWorld.Lib.Reusable Require Import YL0g YL0i YL0s YL1a YN33 YN0i YN10 YN0x YN23.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN2b YN25.
From NativeWorld.Lib.Reusable Require Import YN0w.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZTraceSpec ZShape.
Section Allocator.
Context {rc : RunCeil}.
Let AMH : forall fx : FPState, @alloc_meta_hyp fx rc src0_msyms :=
  fun fx => (@NativeWorld.Lib.Reusable.YN0i.src0_alloc_meta native_image_ctx) fx rc.
Let ASH : forall fx : FPState, @alloc_slot_hyp fx rc src0_msyms :=
  fun fx => (@NativeWorld.Lib.Reusable.YN10.src0_alloc_slot native_image_ctx) fx rc.
Let MSH : forall fx : FPState, @malloc_small_hyp fx rc src0_msyms :=
  fun fx => (@NativeWorld.Lib.Reusable.YN23.src0_malloc_small native_image_ctx) fx rc (ASH fx).
Let NTA : forall fx : FPState, @NativeWorld.Lib.Reusable.YN0w.ntA_hyp fx rc src0_msyms :=
  fun fx => (@NativeWorld.Lib.Reusable.YN0x.src0_ntA native_image_ctx) fx rc.
Definition tgt_API : AllocAPI src0_msyms := src0_API AMH MSH NTA.
Theorem tgt_allocator_extra : AllocExtra src0_msyms (aa_MR tgt_API).
Proof. apply MRx_AllocExtra. Qed.
End Allocator.

End NativeWorldImage.
