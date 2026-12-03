(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 18 functions, 1952 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_avcodec_is_open: avcodec_is_open, 3 instructions at 0x9f0e8, libavcodec/avcodec.c:705-705
    t_get_bit_rate: get_bit_rate, 34 instructions at 0x9f0f4, libavcodec/avcodec.c:120-142
    t_ff_codec_close: ff_codec_close, 110 instructions at 0x9f17c, libavcodec/avcodec.c:445-705,./libavutil/refstruct.h:294-294
    t_avcodec_flush_buffers: avcodec_flush_buffers, 64 instructions at 0x9f334, libavcodec/avcodec.c:391-420
    t_avsubtitle_free: avsubtitle_free, 46 instructions at 0x9f434, libavcodec/avcodec.c:423-442
    t_avcodec_receive_frame: avcodec_receive_frame, 35 instructions at 0x9f4ec, libavcodec/avcodec.c:705-723
    t_ff_default_get_supported_config: ff_default_get_supported_config, 140 instructions at 0x9f578, libavcodec/avcodec.c:772-821,./libavutil/common.h:437-441
    t_avcodec_get_supported_config: avcodec_get_supported_config, 22 instructions at 0x9f7a8, libavcodec/avcodec.c:826-840
    t_avcodec_default_get_encode_buffer: avcodec_default_get_encode_buffer, 45 instructions at 0x9f800, libavcodec/encode.c:85-104
    t_ff_get_encode_buffer: ff_get_encode_buffer, 70 instructions at 0x9f8b4, libavcodec/encode.c:107-135
    t_ff_encode_encode_cb: ff_encode_encode_cb, 272 instructions at 0x9f9cc, libavcodec/encode.c:142-339,libavcodec/encode.h:101-113,./libavutil/common.h:358-358
    t_ff_encode_preinit: ff_encode_preinit, 619 instructions at 0x9fe30, libavcodec/encode.c:698-987,./libavutil/frame.h:1207-1207
    t_ff_encode_receive_frame: ff_encode_receive_frame, 23 instructions at 0xa07dc, libavcodec/encode.c:1013-1022
    t_ff_encode_flush_buffers: ff_encode_flush_buffers, 17 instructions at 0xa0838, libavcodec/encode.c:1025-1032
    t_ff_encode_internal_alloc: ff_encode_internal_alloc, 2 instructions at 0xa087c, libavcodec/encode.c:1036-1036
    t_ff_frame_thread_encoder_init: ff_frame_thread_encoder_init, 289 instructions at 0xa0884, libavcodec/frame_thread_encoder.c:121-273
    t_worker: worker, 98 instructions at 0xa0d08, libavcodec/frame_thread_encoder.c:78-118
    t_ff_frame_thread_encoder_free: ff_frame_thread_encoder_free, 63 instructions at 0xa0e90, libavcodec/frame_thread_encoder.c:276-298
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_avcodec_is_open : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f0e8%Z 3%nat TEmpty.
Lemma t_avcodec_is_open_ok : table_ok Plain.M.loaded_segments t_avcodec_is_open.
Proof.
  assert (E : t_avcodec_is_open = build_table Plain.M.loaded_segments 0x9f0e8%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_get_bit_rate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f0f4%Z 34%nat TEmpty.
Lemma t_get_bit_rate_ok : table_ok Plain.M.loaded_segments t_get_bit_rate.
Proof.
  assert (E : t_get_bit_rate = build_table Plain.M.loaded_segments 0x9f0f4%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_codec_close : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f17c%Z 110%nat TEmpty.
Lemma t_ff_codec_close_ok : table_ok Plain.M.loaded_segments t_ff_codec_close.
Proof.
  assert (E : t_ff_codec_close = build_table Plain.M.loaded_segments 0x9f17c%Z 110%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_flush_buffers : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f334%Z 64%nat TEmpty.
Lemma t_avcodec_flush_buffers_ok : table_ok Plain.M.loaded_segments t_avcodec_flush_buffers.
Proof.
  assert (E : t_avcodec_flush_buffers = build_table Plain.M.loaded_segments 0x9f334%Z 64%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avsubtitle_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f434%Z 46%nat TEmpty.
Lemma t_avsubtitle_free_ok : table_ok Plain.M.loaded_segments t_avsubtitle_free.
Proof.
  assert (E : t_avsubtitle_free = build_table Plain.M.loaded_segments 0x9f434%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_receive_frame : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f4ec%Z 35%nat TEmpty.
Lemma t_avcodec_receive_frame_ok : table_ok Plain.M.loaded_segments t_avcodec_receive_frame.
Proof.
  assert (E : t_avcodec_receive_frame = build_table Plain.M.loaded_segments 0x9f4ec%Z 35%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_default_get_supported_config : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f578%Z 140%nat TEmpty.
Lemma t_ff_default_get_supported_config_ok : table_ok Plain.M.loaded_segments t_ff_default_get_supported_config.
Proof.
  assert (E : t_ff_default_get_supported_config = build_table Plain.M.loaded_segments 0x9f578%Z 140%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_get_supported_config : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f7a8%Z 22%nat TEmpty.
Lemma t_avcodec_get_supported_config_ok : table_ok Plain.M.loaded_segments t_avcodec_get_supported_config.
Proof.
  assert (E : t_avcodec_get_supported_config = build_table Plain.M.loaded_segments 0x9f7a8%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_default_get_encode_buffer : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f800%Z 45%nat TEmpty.
Lemma t_avcodec_default_get_encode_buffer_ok : table_ok Plain.M.loaded_segments t_avcodec_default_get_encode_buffer.
Proof.
  assert (E : t_avcodec_default_get_encode_buffer = build_table Plain.M.loaded_segments 0x9f800%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_get_encode_buffer : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f8b4%Z 70%nat TEmpty.
Lemma t_ff_get_encode_buffer_ok : table_ok Plain.M.loaded_segments t_ff_get_encode_buffer.
Proof.
  assert (E : t_ff_get_encode_buffer = build_table Plain.M.loaded_segments 0x9f8b4%Z 70%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_encode_encode_cb : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9f9cc%Z 281%nat TEmpty.
Lemma t_ff_encode_encode_cb_ok : table_ok Plain.M.loaded_segments t_ff_encode_encode_cb.
Proof.
  assert (E : t_ff_encode_encode_cb = build_table Plain.M.loaded_segments 0x9f9cc%Z 281%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_encode_preinit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9fe30%Z 619%nat TEmpty.
Lemma t_ff_encode_preinit_ok : table_ok Plain.M.loaded_segments t_ff_encode_preinit.
Proof.
  assert (E : t_ff_encode_preinit = build_table Plain.M.loaded_segments 0x9fe30%Z 619%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_encode_receive_frame : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa07dc%Z 23%nat TEmpty.
Lemma t_ff_encode_receive_frame_ok : table_ok Plain.M.loaded_segments t_ff_encode_receive_frame.
Proof.
  assert (E : t_ff_encode_receive_frame = build_table Plain.M.loaded_segments 0xa07dc%Z 23%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_encode_flush_buffers : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa0838%Z 17%nat TEmpty.
Lemma t_ff_encode_flush_buffers_ok : table_ok Plain.M.loaded_segments t_ff_encode_flush_buffers.
Proof.
  assert (E : t_ff_encode_flush_buffers = build_table Plain.M.loaded_segments 0xa0838%Z 17%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_encode_internal_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa087c%Z 2%nat TEmpty.
Lemma t_ff_encode_internal_alloc_ok : table_ok Plain.M.loaded_segments t_ff_encode_internal_alloc.
Proof.
  assert (E : t_ff_encode_internal_alloc = build_table Plain.M.loaded_segments 0xa087c%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_frame_thread_encoder_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa0884%Z 289%nat TEmpty.
Lemma t_ff_frame_thread_encoder_init_ok : table_ok Plain.M.loaded_segments t_ff_frame_thread_encoder_init.
Proof.
  assert (E : t_ff_frame_thread_encoder_init = build_table Plain.M.loaded_segments 0xa0884%Z 289%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_worker : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa0d08%Z 98%nat TEmpty.
Lemma t_worker_ok : table_ok Plain.M.loaded_segments t_worker.
Proof.
  assert (E : t_worker = build_table Plain.M.loaded_segments 0xa0d08%Z 98%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_frame_thread_encoder_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa0e90%Z 63%nat TEmpty.
Lemma t_ff_frame_thread_encoder_free_ok : table_ok Plain.M.loaded_segments t_ff_frame_thread_encoder_free.
Proof.
  assert (E : t_ff_frame_thread_encoder_free = build_table Plain.M.loaded_segments 0xa0e90%Z 63%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
