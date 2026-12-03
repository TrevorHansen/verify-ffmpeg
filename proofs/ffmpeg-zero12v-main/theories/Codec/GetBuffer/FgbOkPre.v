(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** The class precondition of ff_get_buffer's success outcome ([GBpre_ok]), used by [FgbSok6.ffgb_ok_holds] and the
    three-way join ([FfgbCodec4]). *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From Stdlib Require Import ZArith List.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YM06 YM02 YP09 YO0i YO0f YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YO0d YO0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FgbSok NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr2.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FgbSok3.
Require NativeWorld.Exp.AvPreAll NativeWorld.Exp.AlPre NativeWorld.Exp.RsRun.
Open Scope Z_scope.
Module K := NativeWorld.ZERO12V.Codec.GetBuffer.FgbSok.
Module G := NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr2.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Section c. Context {rc : RunCeil}.
(* CLASS PRECONDITION of the success outcome: [FgbSok.sok_pre] (the context, the frame as the decode layer leaves it,
   dimensions in [1, 16384], coded size = size, flags 0, SAR {0, 1}, no side data, ...), [FgbSok3.fgb2_cls]
   (fuzz_get_buffer2's budget, codec id, rooms, allocator constants, avctx's 880 bytes in one live block), room for the
   FrameDecodeData block after the nine allocations, and the three image cells the refstruct allocation reads
   (max_alloc_size, __malloc_replaced = 0, the RefCount GOT word = av_free) *)
Definition GBpre_ok (h : hstate) (cf : Z * Z) : Prop :=
  let '(c, f) := cf in exists w ht maxp avci lpp pt fl alloc maxa b0,
    K.sok_pre h c f w ht maxp avci lpp pt fl /\ fgb2_cls h c w ht alloc maxa b0 /\ room (G.rb_fgb2 b0 w ht) 72 /\
    word_mem zsegs (h_mem h) NativeWorld.Exp.AvPreAll.MAXA NativeWorld.Exp.AvPreAll.MAXV /\
    (forall i, 0 <= i < 4 -> mbyte zsegs (h_mem h) (NativeWorld.Exp.AlPre.REPL + i) = Some (Z_to_bv 8 0)) /\
    word_mem zsegs (h_mem h) NativeWorld.Exp.RsRun.RSGOT CA_av_free.

End c.
End NativeWorldImage.
