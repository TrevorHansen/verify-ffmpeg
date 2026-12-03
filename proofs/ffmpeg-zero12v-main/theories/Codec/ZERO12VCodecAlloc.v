(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** Codec side, allocation and release: closed contract theorems for the root's allocator instance
    ([ZERO12VCodecPremises.codec_API], every run image and ceiling), and [fuzz_get_buffer2]'s success contract in the
    rbound form with the [av_buffer_allocz] premise discharged.

    Additive to [ZERO12VCodec.v] (which is not modified): the theorems here do not use [P_buffer_allocz].

      zero12v_posix_memalign        posix_memalign(res, 16, n), res a caller local       (Alloc/PmBridge)
      zero12v_av_malloc_all         av_malloc(n), 0 < n <= INT_MAX                         (Alloc/AvBridgeAll)
      zero12v_av_mallocz            av_mallocz(n)                                          (Alloc/Avmz)
      zero12v_buffer_alloc          av_buffer_alloc(n) (av_buffer_create inlined)          (Alloc/Ba)
      zero12v_buffer_allocz         av_buffer_allocz(n): [Bz.S_buffer_allocz3]             (Alloc/Bz)
      zero12v_refstruct_alloc0      av_refstruct_alloc_ext_c(size, 0, opaque, free_cb)     (Alloc/Rs)
      zero12v_av_free               av_free(p): [FreeBridge.S_free] at av_free             (Alloc/Fr)
      zero12v_refstruct_unref_null  av_refstruct_unref(objp) with *objp = NULL             (Alloc/Un)
      zero12v_free2, zero12v_av_free2 free(p), av_free(p): [FreeChain.S_free2], the post exporting the abstract free step
                                  [FreeChain.fstep] (so [FreeChain.RK_fchain] applies)       (Alloc/FreeChain, Fr)
      zero12v_refstruct_unref1      av_refstruct_unref(objp), *objp a RefCount object with refcount 1, free_cb =
                                  decode_data_free, no hwaccel_priv_free: freed, *objp = NULL (Alloc/RsUn)
      zero12v_av_freep              av_freep(a), *a a live block: freed, *a = NULL             (Alloc/FreeP)
      zero12v_buffer_unref1         av_buffer_unref(bufp), last reference, default free: the ref, data and buffer
                                  blocks freed, *bufp = NULL                                 (Alloc/BufUn)
      zero12v_codec_fgb2_r          [Gb2Chainr.S_fgb2_ok ALpre b0 fv stk]: [ZERO12VCodec.zero12v_codec_fgb2] with the room as
                                  an rbound and without [P_buffer_allocz]

    The four remaining callee premises of [zero12v_codec_fgb2_r] are those of [zero12v_codec_fgb2]; they are not provable
    as stated (README, "Codec side"), so this theorem has the same standing as [zero12v_codec_fgb2] until the corrected
    callee statements are merged in. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.Exp.VnWire.
Require NativeWorld.Exp.AlBig4.
From Stdlib Require Import ZArith List Lia.
From ProofKit.Reusable Require Import YP09 YM05 YO0i YO0f.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO0d YL01 YO0o.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Spec.
Require NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr.
From NativeWorld.Exp Require Import PmPre AvPreAll AvGlueAll AvmzRun BaRun RsRun FrRun UnRun FpRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FreeBridge PmBridge AvBridgeAll Avmz Ba Bz Rs FreeChain Fr Un RsUn BufUn FreeP.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VCodecFacts ZERO12VCodecPremises.
Open Scope Z_scope.

Local Notation AXof image rc := (@NativeWorld.Exp.VnWire.vnull_AX image rc).

Theorem zero12v_posix_memalign : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_posix_memalign image rc) PM_ENTRY.
Proof.
intros image rc.
exact (@pm_holds image rc (codec_API image rc)
         (fun fx => @NativeWorld.Exp.AlBig4.src0_pm16_all image fx rc (@aa_malloc rc _ (codec_API image rc) fx))
         (@codec_IMG_64 image) (@codec_ERRNO_blk image _ (AXof image rc))).
Qed.

Theorem zero12v_av_malloc_all : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_av_malloc_all image rc) AV_ENTRY.
Proof.
intros image rc.
exact (@av_malloc_all_holds image rc (codec_API image rc)
         (fun fx => @src0_av_all image fx rc (@aa_malloc rc _ (codec_API image rc) fx))
         (@codec_IMG_64 image) (@codec_ERRNO_blk image _ (AXof image rc))).
Qed.

Theorem zero12v_av_mallocz : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_av_mallocz image rc) AVZ_ENTRY.
Proof.
intros image rc.
exact (@av_mallocz_holds image rc (codec_API image rc) (AXof image rc) (zero12v_posix_memalign image rc)
         (@codec_IMG_64 image) (@codec_ERRNO_blk image _ (AXof image rc))).
Qed.

Theorem zero12v_buffer_alloc : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_buffer_alloc3 image rc) BA_ENTRY.
Proof.
intros image rc.
exact (@av_buffer_alloc_holds image rc (codec_API image rc) (AXof image rc) (zero12v_av_malloc_all image rc) (zero12v_av_mallocz image rc)).
Qed.

Theorem zero12v_buffer_allocz : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_buffer_allocz3 image rc) BZ_ENTRY.
Proof.
intros image rc.
exact (@av_buffer_allocz_holds image rc (codec_API image rc) (AXof image rc) (zero12v_buffer_alloc image rc)).
Qed.

Theorem zero12v_refstruct_alloc0 : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_refstruct_alloc0 image rc) RS_ENTRY.
Proof.
intros image rc.
exact (@av_refstruct_alloc0_holds image rc (codec_API image rc) (AXof image rc) (zero12v_av_malloc_all image rc)).
Qed.

Theorem zero12v_av_free : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_free image rc) AVF.
Proof.
intros image rc.
exact (@av_free_holds image rc (codec_API image rc) (@free_holds image rc (codec_API image rc) (@codec_IMG_64 image))).
Qed.

Theorem zero12v_refstruct_unref_null : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_refstruct_unref_null image) RU_ENTRY.
Proof.
intros image rc. exact (@av_refstruct_unref_null_holds image rc (codec_API image rc) (AXof image rc)).
Qed.

Theorem zero12v_free2 : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_free2 image rc) (ms_free (@NativeWorld.YH02.src0_msyms image)).
Proof. intros image rc. exact (@free2_holds image rc (codec_API image rc) (@codec_IMG_64 image)). Qed.

Theorem zero12v_av_free2 : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_free2 image rc) AVF.
Proof. intros image rc. exact (@av_free2_holds image rc (codec_API image rc) (zero12v_free2 image rc)). Qed.

Theorem zero12v_refstruct_unref1 : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_refstruct_unref1 image rc) RU_ENTRY.
Proof. intros image rc. exact (@av_refstruct_unref1_holds image rc (codec_API image rc) (AXof image rc) (zero12v_av_free2 image rc)). Qed.

Theorem zero12v_av_freep : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_freep image rc) FP_ENTRY.
Proof. intros image rc. exact (@av_freep_holds image rc (codec_API image rc) (AXof image rc) (zero12v_free2 image rc)). Qed.

Theorem zero12v_buffer_unref1 : forall (image : NativeRunImage) (rc : RunCeil),
  s_holds (codec_API image rc) (@S_buffer_unref1 image rc) BU_ENTRY.
Proof.
intros image rc.
exact (@av_buffer_unref1_holds image rc (codec_API image rc) (AXof image rc) (zero12v_free2 image rc) (zero12v_av_free2 image rc)).
Qed.

(** fuzz_get_buffer2(avctx, frame, flags) on the success path, rbound form: [Gb2Chainr.S_fgb2_ok].  The entry bound
    [b0] and the GOT word value [fv] are parameters of the contract family; the post gives [res_ok] for the nine
    allocations and their abstract paths ([MChain.mchain]). *)
Theorem zero12v_codec_fgb2_r :
  forall (ALpre : pre_family Z) (b0 : rbound) (fv stk ALstk FLstk MSstk FPstk : Z),
  0 <= ALstk ->
  176 + ALstk <= stk /\ 176 + FLstk <= stk /\ 176 + MSstk <= stk /\ 176 + FPstk <= stk ->
  176 + BZ_STACK <= stk ->
  P_align_dimensions2 ALstk ALpre -> P_align_dimensions2_pre_local ALpre ->
  P_fill_linesizes FLstk -> P_memset0 MSstk -> P_fill_plane_sizes FPstk ->
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr.S_fgb2_ok image rc (ALpre image rc) b0 fv stk) FGB2.
Proof.
intros ALpre b0 fv stk ALstk FLstk MSstk FPstk HA0 Hstk HstkAB HAL HALl HFL HMS HFP image rc.
exact (@NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr.fgb2_ok_holds image rc (ALpre image rc) b0 fv stk (codec_API image rc) (AXof image rc)
         (@codec_ERRNO_LOW image rc) ALstk HA0 (HAL image rc) FLstk MSstk FPstk Hstk HstkAB (HFL image rc) (HMS image rc) (HFP image rc)
         (zero12v_buffer_allocz image rc) (HALl image rc) (@codec_ALLOC_img image) (@codec_ALLOC_ctx image) (@codec_ALLOC_static image)
         (@codec_ERRNO_blk image _ (AXof image rc))).
Qed.

Print Assumptions zero12v_buffer_allocz.
Print Assumptions zero12v_refstruct_alloc0.
Print Assumptions zero12v_av_free.
Print Assumptions zero12v_refstruct_unref_null.
Print Assumptions zero12v_refstruct_unref1.
Print Assumptions zero12v_buffer_unref1.
Print Assumptions zero12v_av_freep.
Print Assumptions zero12v_codec_fgb2_r.
