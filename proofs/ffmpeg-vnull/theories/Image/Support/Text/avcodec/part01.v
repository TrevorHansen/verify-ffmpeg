(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 27 functions, 2066 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_codec_iterate: av_codec_iterate, 11 instructions at 0x92ae4, libavcodec/allcodecs.c:953-961
    t_avcodec_find_encoder: avcodec_find_encoder, 24 instructions at 0x92b10, libavcodec/allcodecs.c:954-995
    t_avcodec_find_decoder: avcodec_find_decoder, 24 instructions at 0x92b70, libavcodec/allcodecs.c:954-1000
    t_null_decode: null_decode, 3 instructions at 0x92bd0, libavcodec/null.c:31-32
    t_avcodec_alloc_context3: avcodec_alloc_context3, 114 instructions at 0x92bdc, libavcodec/options.c:94-166
    t_avcodec_free_context: avcodec_free_context, 34 instructions at 0x92da4, libavcodec/options.c:169-186
    t_context_to_name: context_to_name, 8 instructions at 0x92e2c, libavcodec/options.c:42-49
    t_get_category: get_category, 9 instructions at 0x92e4c, libavcodec/options.c:72-76
    t_codec_child_next: codec_child_next, 10 instructions at 0x92e70, libavcodec/options.c:54-57
    t_codec_child_class_iterate: codec_child_class_iterate, 13 instructions at 0x92e98, libavcodec/options.c:60-67
    t_avcodec_default_get_buffer2: avcodec_default_get_buffer2, 434 instructions at 0x92ecc, libavcodec/get_buffer.c:67-291,./libavutil/refstruct.h:97-97
    t_frame_pool_free: frame_pool_free, 15 instructions at 0x93594, libavcodec/get_buffer.c:57-63
    t_av_codec_is_encoder: av_codec_is_encoder, 6 instructions at 0x978dc, libavcodec/utils.c:82-82
    t_av_codec_is_decoder: av_codec_is_decoder, 4 instructions at 0x978f4, libavcodec/utils.c:88-88
    t_ff_set_dimensions: ff_set_dimensions, 36 instructions at 0x97904, libavcodec/utils.c:92-103
    t_avcodec_align_dimensions2: avcodec_align_dimensions2, 169 instructions at 0x97a20, libavcodec/utils.c:143-364
    t_avcodec_get_name: avcodec_get_name, 15 instructions at 0x97cc4, libavcodec/utils.c:425-431
    t_av_get_exact_bits_per_sample: av_get_exact_bits_per_sample, 69 instructions at 0x97d00, libavcodec/utils.c:462-533
    t_av_get_bits_per_sample: av_get_bits_per_sample, 34 instructions at 0x97e14, libavcodec/utils.c:558-578
    t_avcodec_get_hw_config: avcodec_get_hw_config, 20 instructions at 0x988b4, libavcodec/utils.c:865-874
    t_avcodec_descriptor_get: avcodec_descriptor_get, 15 instructions at 0x98a20, libavcodec/codec_desc.c:3931-3932
    t_descriptor_compare: descriptor_compare, 4 instructions at 0x98a5c, libavcodec/codec_desc.c:3924-3927
    t_ff_decode_get_packet: ff_decode_get_packet, 230 instructions at 0x98a6c, libavcodec/decode.c:125-284,libavcodec/bytestream.h:92-92
    t_ff_decode_receive_frame_internal: ff_decode_receive_frame_internal, 282 instructions at 0x98e04, libavcodec/decode.c:433-662
    t_discard_samples: discard_samples, 280 instructions at 0x9926c, libavcodec/decode.c:323-423,./libavutil/common.h:358-377
    t_avcodec_send_packet: avcodec_send_packet, 68 instructions at 0x99704, libavcodec/decode.c:735-765
    t_decode_receive_frame_internal: decode_receive_frame_internal, 135 instructions at 0x99814, libavcodec/decode.c:301-732
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_codec_iterate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92ae4%Z 11%nat TEmpty.
Lemma t_av_codec_iterate_ok : table_ok Plain.M.loaded_segments t_av_codec_iterate.
Proof.
  assert (E : t_av_codec_iterate = build_table Plain.M.loaded_segments 0x92ae4%Z 11%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_find_encoder : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92b10%Z 24%nat TEmpty.
Lemma t_avcodec_find_encoder_ok : table_ok Plain.M.loaded_segments t_avcodec_find_encoder.
Proof.
  assert (E : t_avcodec_find_encoder = build_table Plain.M.loaded_segments 0x92b10%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_find_decoder : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92b70%Z 24%nat TEmpty.
Lemma t_avcodec_find_decoder_ok : table_ok Plain.M.loaded_segments t_avcodec_find_decoder.
Proof.
  assert (E : t_avcodec_find_decoder = build_table Plain.M.loaded_segments 0x92b70%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_null_decode : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92bd0%Z 3%nat TEmpty.
Lemma t_null_decode_ok : table_ok Plain.M.loaded_segments t_null_decode.
Proof.
  assert (E : t_null_decode = build_table Plain.M.loaded_segments 0x92bd0%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_alloc_context3 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92bdc%Z 114%nat TEmpty.
Lemma t_avcodec_alloc_context3_ok : table_ok Plain.M.loaded_segments t_avcodec_alloc_context3.
Proof.
  assert (E : t_avcodec_alloc_context3 = build_table Plain.M.loaded_segments 0x92bdc%Z 114%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_free_context : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92da4%Z 34%nat TEmpty.
Lemma t_avcodec_free_context_ok : table_ok Plain.M.loaded_segments t_avcodec_free_context.
Proof.
  assert (E : t_avcodec_free_context = build_table Plain.M.loaded_segments 0x92da4%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_context_to_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92e2c%Z 8%nat TEmpty.
Lemma t_context_to_name_ok : table_ok Plain.M.loaded_segments t_context_to_name.
Proof.
  assert (E : t_context_to_name = build_table Plain.M.loaded_segments 0x92e2c%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_get_category : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92e4c%Z 9%nat TEmpty.
Lemma t_get_category_ok : table_ok Plain.M.loaded_segments t_get_category.
Proof.
  assert (E : t_get_category = build_table Plain.M.loaded_segments 0x92e4c%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_codec_child_next : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92e70%Z 10%nat TEmpty.
Lemma t_codec_child_next_ok : table_ok Plain.M.loaded_segments t_codec_child_next.
Proof.
  assert (E : t_codec_child_next = build_table Plain.M.loaded_segments 0x92e70%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_codec_child_class_iterate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92e98%Z 13%nat TEmpty.
Lemma t_codec_child_class_iterate_ok : table_ok Plain.M.loaded_segments t_codec_child_class_iterate.
Proof.
  assert (E : t_codec_child_class_iterate = build_table Plain.M.loaded_segments 0x92e98%Z 13%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_default_get_buffer2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92ecc%Z 434%nat TEmpty.
Lemma t_avcodec_default_get_buffer2_ok : table_ok Plain.M.loaded_segments t_avcodec_default_get_buffer2.
Proof.
  assert (E : t_avcodec_default_get_buffer2 = build_table Plain.M.loaded_segments 0x92ecc%Z 434%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_frame_pool_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93594%Z 15%nat TEmpty.
Lemma t_frame_pool_free_ok : table_ok Plain.M.loaded_segments t_frame_pool_free.
Proof.
  assert (E : t_frame_pool_free = build_table Plain.M.loaded_segments 0x93594%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_codec_is_encoder : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x978dc%Z 6%nat TEmpty.
Lemma t_av_codec_is_encoder_ok : table_ok Plain.M.loaded_segments t_av_codec_is_encoder.
Proof.
  assert (E : t_av_codec_is_encoder = build_table Plain.M.loaded_segments 0x978dc%Z 6%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_codec_is_decoder : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x978f4%Z 4%nat TEmpty.
Lemma t_av_codec_is_decoder_ok : table_ok Plain.M.loaded_segments t_av_codec_is_decoder.
Proof.
  assert (E : t_av_codec_is_decoder = build_table Plain.M.loaded_segments 0x978f4%Z 4%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_set_dimensions : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97904%Z 36%nat TEmpty.
Lemma t_ff_set_dimensions_ok : table_ok Plain.M.loaded_segments t_ff_set_dimensions.
Proof.
  assert (E : t_ff_set_dimensions = build_table Plain.M.loaded_segments 0x97904%Z 36%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_align_dimensions2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97a20%Z 169%nat TEmpty.
Lemma t_avcodec_align_dimensions2_ok : table_ok Plain.M.loaded_segments t_avcodec_align_dimensions2.
Proof.
  assert (E : t_avcodec_align_dimensions2 = build_table Plain.M.loaded_segments 0x97a20%Z 169%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_get_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97cc4%Z 15%nat TEmpty.
Lemma t_avcodec_get_name_ok : table_ok Plain.M.loaded_segments t_avcodec_get_name.
Proof.
  assert (E : t_avcodec_get_name = build_table Plain.M.loaded_segments 0x97cc4%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_exact_bits_per_sample : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97d00%Z 69%nat TEmpty.
Lemma t_av_get_exact_bits_per_sample_ok : table_ok Plain.M.loaded_segments t_av_get_exact_bits_per_sample.
Proof.
  assert (E : t_av_get_exact_bits_per_sample = build_table Plain.M.loaded_segments 0x97d00%Z 69%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_bits_per_sample : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97e14%Z 34%nat TEmpty.
Lemma t_av_get_bits_per_sample_ok : table_ok Plain.M.loaded_segments t_av_get_bits_per_sample.
Proof.
  assert (E : t_av_get_bits_per_sample = build_table Plain.M.loaded_segments 0x97e14%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_get_hw_config : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x988b4%Z 20%nat TEmpty.
Lemma t_avcodec_get_hw_config_ok : table_ok Plain.M.loaded_segments t_avcodec_get_hw_config.
Proof.
  assert (E : t_avcodec_get_hw_config = build_table Plain.M.loaded_segments 0x988b4%Z 20%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_descriptor_get : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x98a20%Z 15%nat TEmpty.
Lemma t_avcodec_descriptor_get_ok : table_ok Plain.M.loaded_segments t_avcodec_descriptor_get.
Proof.
  assert (E : t_avcodec_descriptor_get = build_table Plain.M.loaded_segments 0x98a20%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_descriptor_compare : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x98a5c%Z 4%nat TEmpty.
Lemma t_descriptor_compare_ok : table_ok Plain.M.loaded_segments t_descriptor_compare.
Proof.
  assert (E : t_descriptor_compare = build_table Plain.M.loaded_segments 0x98a5c%Z 4%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_get_packet : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x98a6c%Z 230%nat TEmpty.
Lemma t_ff_decode_get_packet_ok : table_ok Plain.M.loaded_segments t_ff_decode_get_packet.
Proof.
  assert (E : t_ff_decode_get_packet = build_table Plain.M.loaded_segments 0x98a6c%Z 230%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_receive_frame_internal : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x98e04%Z 282%nat TEmpty.
Lemma t_ff_decode_receive_frame_internal_ok : table_ok Plain.M.loaded_segments t_ff_decode_receive_frame_internal.
Proof.
  assert (E : t_ff_decode_receive_frame_internal = build_table Plain.M.loaded_segments 0x98e04%Z 282%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_discard_samples : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9926c%Z 294%nat TEmpty.
Lemma t_discard_samples_ok : table_ok Plain.M.loaded_segments t_discard_samples.
Proof.
  assert (E : t_discard_samples = build_table Plain.M.loaded_segments 0x9926c%Z 294%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_send_packet : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x99704%Z 68%nat TEmpty.
Lemma t_avcodec_send_packet_ok : table_ok Plain.M.loaded_segments t_avcodec_send_packet.
Proof.
  assert (E : t_avcodec_send_packet = build_table Plain.M.loaded_segments 0x99704%Z 68%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_decode_receive_frame_internal : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x99814%Z 135%nat TEmpty.
Lemma t_decode_receive_frame_internal_ok : table_ok Plain.M.loaded_segments t_decode_receive_frame_internal.
Proof.
  assert (E : t_decode_receive_frame_internal = build_table Plain.M.loaded_segments 0x99814%Z 135%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
