(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** Codec side of the ZERO12V proof: the OPEN obligations, each a named closed statement.

    Working rule: state the premise here, keep everything compiling, swap in the proof later.  A premise is closed
    by proving its definition (for the parameters the consumer chose) and deleting it from the implication theorems
    of [ZERO12VCodec.v].  Nothing in this file is assumed anywhere: these are definitions, not axioms.

    All contracts are [FnLang.scontract]s (the FnForm2 form) judged by [FnLang.s_holds] against the root's own
    allocator instance [ZAllocator.tgt_API], for every run image and ceiling -- the instance the harness-side call
    rules use ([ZERO12VLarge.P2f_decode_on]).

    Parameters.  The callee contracts leave the callee's stack bound and its own precondition to whoever proves the
    callee, so each premise is a family over them:
      - a stack bound ([GBstk], [LOGstk], [ALstk], ...), in bytes below the entry sp;
      - a precondition family ([GBpre], [LOGpre], [ALpre]) indexed by run image and ceiling;
      - [sar_ok w h sar]: the meaning of [av_image_check_sar (w, h, sar) >= 0], which is not modelled.
    The implication theorems quantify over these and carry the arithmetic side conditions that relate them. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.ZAllocator.
From Stdlib Require Import ZArith List.
From ProofKit.Reusable Require Import YP09 YM05.
From Exp Require Import LibEntry.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz2.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Spec AbSpec Gb2SpecN.
Open Scope Z_scope.

(** The allocator instance every codec contract is judged against. *)
Definition codec_API (image : NativeRunImage) (rc : RunCeil) := @NativeWorld.Lib.ZAllocator.tgt_API image rc.

(** A precondition family: one predicate per run image and ceiling. *)
Definition pre_family (X : Type) : Type := NativeRunImage -> RunCeil -> hstate -> X -> Prop.

(** Invariance of a precondition under changes above the allocator ceiling (the caller's stack): the form the
    y216 and fuzz_get_buffer2 proofs need of their callees' preconditions. *)
Definition pre_local1 {X : Type} (P : pre_family X) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil) (h h' : hstate) (x : X),
    P image rc h x -> h_L h' = h_L h -> h_A h' = h_A h -> h_md h' = h_md h ->
    (forall a, 0 <= a < alloc_ceiling -> mbyte (@NativeWorld.ZImage.zsegs image) (h_mem h') a = mbyte (@NativeWorld.ZImage.zsegs image) (h_mem h) a) ->
    P image rc h' x.
Definition pre_local2 {X : Type} (P : pre_family X) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil) (h1 h2 : hstate) (x : X),
    @hlow_eq image rc h1 h2 -> P image rc h1 x -> P image rc h2 x.

(** * Premises of the decode contract ([ZERO12VCodec.zero12v_codec_decode]) *)

(** ff_get_buffer(avctx, frame, 0) on the harness's YUV422P16 context: the corrected obligation of exp11
    ([GbFuzz2.S_ff_get_buffer_fuzz2]).  Success: r = 0, three fresh planes ([gb_ok], [fresh_low]), the AVBuffer /
    AVBufferRef / FrameDecodeData blocks and frame fields of [GBok_e], and the exact frame properties [exact_ok]
    (flags |= DISCARD bit of last_pkt_props, colour / alpha / SAR from avctx, pts / duration from last_pkt_props).
    Failure: r = -22 or -12, no new block, the frame back at get_frame_defaults ([GBfail_fuzz2]).  Footprint
    [GBfp_e2]: FRAME_W2, avctx+140, alloc_pixels.  Estimate (exp12 RESULT.md 6): about 4,400-4,600 lines for the
    success side, about 1,500 for the failure exits, plus the allocator-side work under [P_buffer_allocz]. *)
Definition P_ff_get_buffer (sar_ok : Z -> Z -> Z -> Prop) (GBstk : Z) (GBpre : pre_family (Z * Z)) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    @FF_GET_BUFFER_OBLIGATION2 image rc sar_ok GBstk (GBpre image rc) (codec_API image rc).

(** The chosen ff_get_buffer precondition does not depend on memory above the allocator ceiling. *)
Definition P_ff_get_buffer_pre_local (GBpre : pre_family (Z * Z)) : Prop := pre_local2 GBpre.

(** av_log(avctx, 16, fmt) (y216's short-packet path): returns with the heap view unchanged
    ([Y216Spec.S_av_log]).  The old profile proof-kit/contracts/ffmpeg/av-log/codec-context-zero-offset used
    LOGstk = 8256. *)
Definition P_av_log (LOGstk : Z) (LOGpre : pre_family Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_av_log image LOGstk (LOGpre image rc)) AV_LOG.
Definition P_av_log_pre_local (LOGpre : pre_family Z) : Prop := pre_local1 LOGpre.

(** * Premises of fuzz_get_buffer2's success contract ([ZERO12VCodec.zero12v_codec_fgb2]) *)

(** FALSE AS STATED / SUPERSEDED by [P_align_dimensions2_n].  AL: avcodec_align_dimensions2 for pixel format 47
    ([Gb2Spec.S_align_dims2]): the written cells are only writable, not "not owned", so [MR] at the return cannot be
    shown for any [ALpre] (see [Gb2SpecN]).  Kept because [ZERO12VCodec.zero12v_codec_fgb2] names it. *)
Definition P_align_dimensions2 (ALstk : Z) (ALpre : pre_family Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_align_dims2 image ALstk (ALpre image rc)) ALIGN_DIMS.
Definition P_align_dimensions2_pre_local (ALpre : pre_family Z) : Prop := pre_local1 ALpre.

(** FALSE AS STATED / SUPERSEDED by [P_fill_linesizes_n].  FL: av_image_fill_linesizes ([Gb2Spec.S_fill_linesizes]):
    ownership gap, and the descriptor bytes it reads are unconstrained (see [Gb2SpecN]). *)
Definition P_fill_linesizes (FLstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_fill_linesizes image FLstk) FILL_LINESIZES.

(** FALSE AS STATED / SUPERSEDED by the closed [ZERO12VCodec.zero12v_memset0n].  MS: memset(p, 0, n) ([Gb2Spec.S_memset0]).  Not provable as stated (the target may be allocator-owned, and
    MR must hold at the return); [ZERO12VCodec.zero12v_codec_fgb2_ms] replaces it by the proved [Gb2SpecN.S_memset0n].
    AL, FL and FP have the same ownership gap, FL and FP also an unconstrained descriptor read: see [Gb2SpecN]. *)
Definition P_memset0 (MSstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_memset0 image MSstk) MEMSET.

(** FALSE AS STATED / SUPERSEDED by [P_fill_plane_sizes_n].  FP: av_image_fill_plane_sizes
    ([Gb2Spec.S_fill_plane_sizes]): ownership gap and unconstrained descriptor bytes (see [Gb2SpecN]). *)
Definition P_fill_plane_sizes (FPstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_fill_plane_sizes image FPstk) FILL_PLANE_SIZES.

(** AB: av_buffer_allocz(n) in exp13's form ([AbSpec.S_buffer_allocz2], without the owned-set clause): under room
    for three more blocks (at most AB_ROOM - 3 live, each at most AB_MAX) it returns a fresh AVBufferRef, AVBuffer
    and zeroed n-byte data block.  Needs, in the root (exp13 RESULT.md 4-5): av_realizes for all sizes up to
    INT_MAX (re-run AvPre/AvPost with n <= MAXV over pm16_realizes_all), av_mallocz in the driver vocabulary
    (posix_memalign has no FnForm2 contract), st_init_done preserved by malloc (model lemma), the room clause
    restated as res_ok/room, and the av_buffer_* bodies.  Estimate: about 1,200 lines (about 600 with a generic
    single-allocation step lemma) once the allocator pieces exist.  [ZERO12VCodec.zero12v_av_malloc] and
    [ZERO12VCodec.zero12v_free] are the proved primitives underneath. *)
Definition P_buffer_allocz (ABstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (@S_buffer_allocz2 image rc ABstk) BUFFER_ALLOCZ.

(** * Corrected premises of fuzz_get_buffer2's success contract (live; [Gb2SpecN])

    Each adds to the superseded statement: the written cells are not allocator-owned, and (image helpers) the 112
    bytes of av_pix_fmt_descriptors[47] are the loaded image's ([PIXDESC47]).  AL has no free precondition parameter:
    [AL_PRE] is the concrete precondition fuzz_get_buffer2's call state implies (ctx below the ceiling, codec_id 200,
    pix_fmt 47, lowres 0, descriptor and switch-table entry [AL_JT47] unchanged image bytes). *)
Definition P_fill_plane_sizes_n (FPstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_fill_plane_sizes_n (native_image_ctx := image) PIXDESC47 FPstk) FILL_PLANE_SIZES.
Definition P_fill_linesizes_n (FLstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc) (S_fill_linesizes_n (native_image_ctx := image) PIXDESC47 FLstk) FILL_LINESIZES.
Definition P_align_dimensions2_n (ALstk : Z) : Prop :=
  forall (image : NativeRunImage) (rc : RunCeil),
    s_holds (codec_API image rc)
      (S_align_dims2_n (native_image_ctx := image) PIXDESC47 ALstk AL_JT47
         (AL_PRE (native_image_ctx := image) PIXDESC47 AL_JT47)) ALIGN_DIMS.
