(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** The descriptor av_pix_fmt_descriptors[47] (112 bytes, .data.rel.ro) as the fuzz_get_buffer2 chain needs it: image
    data, not an allocator static, outside the allocator context and apart from errno.  Closed by computation, like
    [ZERO12VCodecFacts.codec_ALLOC_*] for alloc_pixels. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.Reusable.YN0d.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr YH03 YL07 YL01 YO0d YN07 YN0d.
From NativeWorld Require Import YH00 YH02 ZImage.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2SpecN.
Open Scope Z_scope.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section c. Context {rc : RunCeil}.
Lemma desc_img : forall i, 0 <= i < 112 -> in_img B (PIXDESC47 + i).
Proof. intros i Hi. apply NativeWorld.Lib.Reusable.YN0d.in_img1_img. hnf. unfold PIXDESC47. lia. Qed.
Lemma desc_static : forall i, 0 <= i < 112 -> ~ static_owned B (PIXDESC47 + i).
Proof. intros i Hi. unfold static_owned, PIXDESC47. cbn.
unfold src0_D_malloc_lock, src0_D_libc, src0_D_got_stack_chk_guard, src0_D_stack_chk_guard, src0_D_debruijn32, src0_D_size_classes,
  src0_D_small_cnt_tab, src0_D_med_cnt_tab, src0_D_vmlock. lia. Qed.
Lemma desc_ctx : forall i, 0 <= i < 112 -> ~ (ms_ctx B <= PIXDESC47 + i < ms_ctx B + CTX_SIZE).
Proof.
intros i Hi. assert (H : (PIXDESC47 + 112 <=? ms_ctx B) || (ms_ctx B + CTX_SIZE <=? PIXDESC47) = true) by (vm_compute; reflexivity).
apply orb_prop in H as [H|H]; apply Z.leb_le in H; lia.
Qed.
Lemma desc_errno : forall i, 0 <= i < 112 -> ~ (errno_addr B <= PIXDESC47 + i < errno_addr B + 4).
Proof.
intros i Hi. assert (H : (PIXDESC47 + 112 <=? errno_addr B) || (errno_addr B + 4 <=? PIXDESC47) = true) by (vm_compute; reflexivity).
apply orb_prop in H as [H|H]; apply Z.leb_le in H; lia.
Qed.
End c.
End NativeWorldImage.
