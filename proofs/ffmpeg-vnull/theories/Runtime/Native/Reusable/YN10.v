From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.Lib.Reusable.YN19.
Require NativeWorld.Lib.Reusable.YN1a.
Require NativeWorld.Lib.Reusable.YN1d.
Require NativeWorld.Lib.Reusable.YN1f.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation NEST_SUCC := (@NativeWorld.Lib.Reusable.YN19.NEST_SUCC native_image_ctx) (only parsing).
Local Notation src0_NEST_SUCC := (@NativeWorld.Lib.Reusable.YN1a.src0_NEST_SUCC native_image_ctx) (only parsing).
Local Notation src0_SEG_head := (@NativeWorld.Lib.Reusable.YN1f.src0_SEG_head native_image_ctx) (only parsing).
Local Notation src0_alloc_meta := (@NativeWorld.Lib.Reusable.YN0i.src0_alloc_meta native_image_ctx) (only parsing).
Local Notation src0_alloc_slot_partial4 := (@NativeWorld.Lib.Reusable.YN19.src0_alloc_slot_partial4 native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
(* Copyright 2026 Anthropic PBC *)
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Theorem Labs, 2026-10: ported to the binaries of release 2026.10.0 and LPS 2afba80c; the theorem statements are restated in the form this release states them. *)
(* Modified by Rares Buhai, 2026-10: copied from proofs/cgif/cgif_file_fuzzer/lib/YN10.v, with its module paths changed. *)
(* Modified by Trevor Hansen, 2026-11: copied from projects/zlib/checksum_fuzzer/proofs/lib/Reusable/YN10.v for ffmpeg_AV_CODEC_ID_ADPCM_IMA_WAV_fuzzer, with its module paths changed. *)
(* Modified by Trevor Hansen, 2026-11: copied from projects/ffmpeg/ffmpeg_AV_CODEC_ID_ADPCM_IMA_WAV_fuzzer/proofs/lib/Reusable/YN10.v for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer, with its module paths changed, and a `Proof using` line added to its proofs (Rocq's own suggestions), so that .vos builds skip them. *)
From ProofKit.Reusable Require YZ00.
From Stdlib Require Import ZArith List Lia Bool.
From NativeWorld Require Import YH00.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YH03.
From NativeWorld Require Import YH02.
From ProofKit.Reusable Require Import YO0i YO0f.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03 YN2b.
From NativeWorld.Lib.Reusable Require Import YN1d YN1f YN19 YN1a YN0i.
From ProofKit.Reusable Require Import YM05.
Unset Lia Cache. Unset Nia Cache.
Section a. Context {fx : PropExec.FPState} {rc : YM05.RunCeil}.
Theorem src0_alloc_slot_of : NEST_SUCC -> alloc_meta_hyp src0_msyms -> alloc_slot_hyp src0_msyms.
Proof. intros SU AMH. exact (src0_alloc_slot_partial4 AMH (src0_SEG_head AMH) SU). Qed.
Theorem src0_alloc_slot : alloc_slot_hyp src0_msyms.
Proof using native_image_ctx. exact (src0_alloc_slot_of src0_NEST_SUCC src0_alloc_meta). Qed.
End a.

End NativeWorldImage.
