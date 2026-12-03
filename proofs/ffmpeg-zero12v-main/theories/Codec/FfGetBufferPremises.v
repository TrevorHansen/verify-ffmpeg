(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** ff_get_buffer for the Y216 case, top-down: the OPEN obligations of its body proof, each a named closed
    statement over the root's allocator instance (as in [ZERO12VCodecPremises.v]).  Statements are in
    [GetBuffer/FfgbSpec.v]; the read-only image is pinned by one invariant, [Lang/ImgRo.IMG_RO FFGB_RO] ([RO]).

    Status (2026-11-17):
      P_count_planes          PROVED: [GetBuffer/CpN.count_planes_holds] (stack 16), applied in [FfgbCodec.v];
      P_check_size2_pos       PROVED: [GetBuffer/CsN.check_size2_pos_holds] (stack 128), applied in [FfgbCodec.v];
      P_check_size2_neg       PROVED for CSpre := [GetBuffer/FgbCsNeg.csn_pre] (imgutils_class's fields, av_log_callback,
                              av_log_level, allocator initialised), stack 64 + 6320: [GetBuffer/FgbCsNeg.check_size2_neg_holds]
                              (av_log on the function's own stack: [GetBuffer/FgbAvLogStk]), applied in [FfgbCodec.v];
      P_frame_props           superseded: ff_decode_frame_props is PROVED in the concrete form ff_get_buffer needs,
                              [GetBuffer/FgbProps.S_frame_props_c] ([frame_props_holds], stack 256; frame at defaults except
                              width / height, no side data, avctx flags 0, SAR {0, 1}; post: only fp_cells change, with the
                              exact values), applied in [FfgbCodec.zero12v_frame_props_c].  [P_frame_props] (the parametric
                              statement over sar_ok / FPpre) is kept only as a statement and is no longer needed;
      P_rs_unref_null         PROVED: [GetBuffer/RuN.rs_unref_null_holds] (stack 32), applied in [FfgbCodec.v];
      P_frame_unref_nobuf     PROVED for FUpre := [GetBuffer/FgbUnref.fu_pre] (the frame at get_frame_defaults, apart from
                              errno, at least 4096, allocator initialised), stack 256: [GetBuffer/FgbUnref.frame_unref_holds],
                              applied in [FfgbCodec.v].  Open for a frame whose fields are not the defaults (the ENOMEM exit:
                              ff_decode_frame_props has written FRAME_W2 fields by then);
      av_refstruct_alloc_ext_c  not a premise: the closed [Alloc/Rs.S_refstruct_alloc0] at the same entry
                              ([ZERO12VCodecAlloc.zero12v_refstruct_alloc0]; [FfgbCodec.zero12v_rs_alloc_ffgb]).  The former
                              [P_rs_alloc_fdd] was removed: its precondition (res_ok, room, RO) lacked three cells the
                              implementation reads (max_alloc_size, __malloc_replaced, the RefCount GOT word), so it was
                              not provable as stated;
      get_buffer2             not a premise here: the caller passes fuzz_get_buffer2's contract (either root version,
                              Gb2Chain.S_fgb2_ok or the staged rbound form Gb2Chainr.S_fgb2_ok) to the body proof;
      av_log                  proved: [Log/AvLog.av_log_holds] (precondition av_log_pre).
    Use: the EINVAL exit is closed with no premise ([FfgbCodec.zero12v_ffgb_einval3_closed],
    [zero12v_decode_einval_closed]).

    Status (2026-11-18, agent ffgb): ff_get_buffer is CLOSED for the harness's Y216 class in the form
    [FfgbSpec5.S_ff_get_buffer_nr] (OBLIGATION4's frame form, plus the width / height argument ranges) with success post
    [FfgbSpec5.GBok_e5] (OBLIGATION4's [GBok_e4] with the resource clause restated: the room premise
    [FgbRes.rooms]): [FfgbCodec4.zero12v_ffgb_joined] (EINVAL class \/ ENOMEM class \/ success class [FgbOkPre.GBpre_ok],
    stack [FfgbCodec4.J_STK]) and the decode contract over it [FfgbCodec4.zero12v_decode_joined].  The success
    outcome alone: [FfgbCodec4.zero12v_ffgb_ok_closed] ([GetBuffer/FgbSok6.ffgb_ok_holds] with every callee discharged:
    fuzz_get_buffer2 by [FfgbCodecG2d.zero12v_codec_fgb2_d], the allocator context by [FfgbCodecCtx.codec_ctx_owned]).
    [P_ff_get_buffer4] below is superseded (its resource clause is not derivable and its argument w / h is pinned only
    modulo 2^32); [P_ff_get_buffer5] is the form that is proved. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.ZAllocator.
From Stdlib Require Import ZArith List.
From ProofKit.Reusable Require Import YP09 YM05 YO0i YO0f.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO0d YO0o.
From NativeWorld.Exp Require Import FfgbRo.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang ImgRo.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec FfgbSpec5.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VCodecPremises.
Open Scope Z_scope.

Definition P_check_size2_pos (CSstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_check_size2_pos (native_image_ctx := image) CSstk) FFGB_CHECK_SIZE2.
Definition P_check_size2_neg (CSstk : Z) (CSpre : pre_family Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_check_size2_neg (native_image_ctx := image) CSstk (CSpre image rc)) FFGB_CHECK_SIZE2.
Definition P_count_planes (CPstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_count_planes (native_image_ctx := image) CPstk) FFGB_COUNT_PLANES.
(** sub-callee of ff_decode_frame_props (fill_frame_props, 0x97514): PROVED, [GetBuffer/FfpN.fill_frame_props_holds] *)
Definition P_fill_frame_props : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_fill_frame_props (native_image_ctx := image)) (FFGB_FRAME_PROPS + 488).
Definition P_rs_unref_null (RUstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_rs_unref_null (native_image_ctx := image) RUstk) FFGB_RS_UNREF.
Definition P_frame_props (sar_ok : Z -> Z -> Z -> Prop) (FPstk : Z) (FPpre : pre_family (Z * Z)) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_frame_props (native_image_ctx := image) sar_ok FPstk (FPpre image rc)) FFGB_FRAME_PROPS.
Definition P_frame_unref_nobuf (FUstk : Z) (FUpre : pre_family Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_frame_unref_nobuf (native_image_ctx := image) FUstk (FUpre image rc)) FFGB_FRAME_UNREF.
(** The target, for the root's allocator instance. *)
Definition P_ff_get_buffer4 (sar_ok : Z -> Z -> Z -> Prop) (Achain : astate -> list (sptr * Z) -> astate -> Prop)
  (GBstk : Z) (GBpre : pre_family (Z * Z)) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    FF_GET_BUFFER_OBLIGATION4 (native_image_ctx := image) sar_ok Achain GBstk (GBpre image rc) (codec_API image rc).
(** The proved form (see the status above). *)
Definition P_ff_get_buffer5 (sar_ok : Z -> Z -> Z -> Prop) (Achain : astate -> list (sptr * Z) -> astate -> Prop)
  (GBstk : Z) (GBpre : pre_family (Z * Z)) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_ff_get_buffer_nr image rc GBstk (GBpre image rc) (GBok_e5 sar_ok Achain)) GbFuzz.FF_GET_BUFFER_PC.
