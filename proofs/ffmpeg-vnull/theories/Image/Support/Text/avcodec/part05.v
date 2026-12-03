(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 28 functions, 1655 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_avcodec_parameters_alloc: avcodec_parameters_alloc, 45 instructions at 0xa0f8c, libavcodec/codec_par.c:34-65
    t_avcodec_parameters_free: avcodec_parameters_free, 50 instructions at 0xa1040, libavcodec/codec_par.c:34-76
    t_avcodec_parameters_copy: avcodec_parameters_copy, 129 instructions at 0xa1108, libavcodec/codec_par.c:34-136
    t_avcodec_parameters_from_context: avcodec_parameters_from_context, 175 instructions at 0xa130c, libavcodec/codec_par.c:34-204
    t_avcodec_parameters_to_context: avcodec_parameters_to_context, 145 instructions at 0xa15c8, libavcodec/codec_par.c:82-273
    t_av_bsf_free: av_bsf_free, 43 instructions at 0xa1808, libavcodec/bsf.c:48-70
    t_av_bsf_alloc: av_bsf_alloc, 56 instructions at 0xa18b4, libavcodec/bsf.c:100-145
    t_av_bsf_init: av_bsf_init, 84 instructions at 0xa1994, libavcodec/bsf.c:148-186
    t_av_bsf_flush: av_bsf_flush, 19 instructions at 0xa1ae4, libavcodec/bsf.c:189-198
    t_av_bsf_send_packet: av_bsf_send_packet, 48 instructions at 0xa1b30, libavcodec/bsf.c:201-226
    t_av_bsf_receive_packet: av_bsf_receive_packet, 3 instructions at 0xa1bf0, libavcodec/bsf.c:230-230
    t_ff_bsf_get_packet_ref: ff_bsf_get_packet_ref, 21 instructions at 0xa1c7c, libavcodec/bsf.c:258-267
    t_av_bsf_list_parse_str: av_bsf_list_parse_str, 166 instructions at 0xa1cd0, libavcodec/bsf.c:420-555
    t_bsf_to_name: bsf_to_name, 3 instructions at 0xa1f68, libavcodec/bsf.c:82-82
    t_bsf_child_next: bsf_child_next, 8 instructions at 0xa1f74, libavcodec/bsf.c:75-78
    t_bsf_list_init: bsf_list_init, 57 instructions at 0xa1f94, libavcodec/bsf.c:282-307
    t_bsf_list_filter: bsf_list_filter, 106 instructions at 0xa2078, libavcodec/bsf.c:230-350
    t_bsf_list_close: bsf_list_close, 26 instructions at 0xa2220, libavcodec/bsf.c:362-369
    t_bsf_list_flush: bsf_list_flush, 36 instructions at 0xa2288, libavcodec/bsf.c:192-359
    t_bsf_list_item_name: bsf_list_item_name, 66 instructions at 0xa2318, libavcodec/bsf.c:373-395
    t_av_bsf_get_by_name: av_bsf_get_by_name, 38 instructions at 0xa2420, libavcodec/bitstream_filters.c:93-116
    t_ff_bsf_child_class_iterate: ff_bsf_child_class_iterate, 18 instructions at 0xa24b8, libavcodec/bitstream_filters.c:93-128
    t_av_parser_init: av_parser_init, 65 instructions at 0x142f8c, libavcodec/parser.c:36-87
    t_av_parser_parse2: av_parser_parse2, 200 instructions at 0x143150, libavcodec/parser.c:94-200
    t_av_parser_close: av_parser_close, 18 instructions at 0x143470, libavcodec/parser.c:205-211
    t_av_parser_iterate: av_parser_iterate, 14 instructions at 0x143798, libavcodec/parsers.c:98-107
    t_ff_thread_progress_init: ff_thread_progress_init, 13 instructions at 0x18ad30, libavcodec/threadprogress.c:35-42
    t_ff_thread_progress_destroy: ff_thread_progress_destroy, 3 instructions at 0x18ad64, libavcodec/threadprogress.c:47-47
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_avcodec_parameters_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa0f8c%Z 45%nat TEmpty.
Lemma t_avcodec_parameters_alloc_ok : table_ok Plain.M.loaded_segments t_avcodec_parameters_alloc.
Proof.
  assert (E : t_avcodec_parameters_alloc = build_table Plain.M.loaded_segments 0xa0f8c%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_parameters_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1040%Z 50%nat TEmpty.
Lemma t_avcodec_parameters_free_ok : table_ok Plain.M.loaded_segments t_avcodec_parameters_free.
Proof.
  assert (E : t_avcodec_parameters_free = build_table Plain.M.loaded_segments 0xa1040%Z 50%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_parameters_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1108%Z 129%nat TEmpty.
Lemma t_avcodec_parameters_copy_ok : table_ok Plain.M.loaded_segments t_avcodec_parameters_copy.
Proof.
  assert (E : t_avcodec_parameters_copy = build_table Plain.M.loaded_segments 0xa1108%Z 129%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_parameters_from_context : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa130c%Z 175%nat TEmpty.
Lemma t_avcodec_parameters_from_context_ok : table_ok Plain.M.loaded_segments t_avcodec_parameters_from_context.
Proof.
  assert (E : t_avcodec_parameters_from_context = build_table Plain.M.loaded_segments 0xa130c%Z 175%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_parameters_to_context : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa15c8%Z 144%nat TEmpty.
Lemma t_avcodec_parameters_to_context_ok : table_ok Plain.M.loaded_segments t_avcodec_parameters_to_context.
Proof.
  assert (E : t_avcodec_parameters_to_context = build_table Plain.M.loaded_segments 0xa15c8%Z 144%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1808%Z 43%nat TEmpty.
Lemma t_av_bsf_free_ok : table_ok Plain.M.loaded_segments t_av_bsf_free.
Proof.
  assert (E : t_av_bsf_free = build_table Plain.M.loaded_segments 0xa1808%Z 43%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa18b4%Z 56%nat TEmpty.
Lemma t_av_bsf_alloc_ok : table_ok Plain.M.loaded_segments t_av_bsf_alloc.
Proof.
  assert (E : t_av_bsf_alloc = build_table Plain.M.loaded_segments 0xa18b4%Z 56%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1994%Z 84%nat TEmpty.
Lemma t_av_bsf_init_ok : table_ok Plain.M.loaded_segments t_av_bsf_init.
Proof.
  assert (E : t_av_bsf_init = build_table Plain.M.loaded_segments 0xa1994%Z 84%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_flush : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1ae4%Z 19%nat TEmpty.
Lemma t_av_bsf_flush_ok : table_ok Plain.M.loaded_segments t_av_bsf_flush.
Proof.
  assert (E : t_av_bsf_flush = build_table Plain.M.loaded_segments 0xa1ae4%Z 19%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_send_packet : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1b30%Z 48%nat TEmpty.
Lemma t_av_bsf_send_packet_ok : table_ok Plain.M.loaded_segments t_av_bsf_send_packet.
Proof.
  assert (E : t_av_bsf_send_packet = build_table Plain.M.loaded_segments 0xa1b30%Z 48%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_receive_packet : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1bf0%Z 3%nat TEmpty.
Lemma t_av_bsf_receive_packet_ok : table_ok Plain.M.loaded_segments t_av_bsf_receive_packet.
Proof.
  assert (E : t_av_bsf_receive_packet = build_table Plain.M.loaded_segments 0xa1bf0%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_bsf_get_packet_ref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1c7c%Z 21%nat TEmpty.
Lemma t_ff_bsf_get_packet_ref_ok : table_ok Plain.M.loaded_segments t_ff_bsf_get_packet_ref.
Proof.
  assert (E : t_ff_bsf_get_packet_ref = build_table Plain.M.loaded_segments 0xa1c7c%Z 21%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_list_parse_str : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1cd0%Z 166%nat TEmpty.
Lemma t_av_bsf_list_parse_str_ok : table_ok Plain.M.loaded_segments t_av_bsf_list_parse_str.
Proof.
  assert (E : t_av_bsf_list_parse_str = build_table Plain.M.loaded_segments 0xa1cd0%Z 166%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_to_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1f68%Z 3%nat TEmpty.
Lemma t_bsf_to_name_ok : table_ok Plain.M.loaded_segments t_bsf_to_name.
Proof.
  assert (E : t_bsf_to_name = build_table Plain.M.loaded_segments 0xa1f68%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_child_next : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1f74%Z 8%nat TEmpty.
Lemma t_bsf_child_next_ok : table_ok Plain.M.loaded_segments t_bsf_child_next.
Proof.
  assert (E : t_bsf_child_next = build_table Plain.M.loaded_segments 0xa1f74%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_list_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa1f94%Z 57%nat TEmpty.
Lemma t_bsf_list_init_ok : table_ok Plain.M.loaded_segments t_bsf_list_init.
Proof.
  assert (E : t_bsf_list_init = build_table Plain.M.loaded_segments 0xa1f94%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_list_filter : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa2078%Z 106%nat TEmpty.
Lemma t_bsf_list_filter_ok : table_ok Plain.M.loaded_segments t_bsf_list_filter.
Proof.
  assert (E : t_bsf_list_filter = build_table Plain.M.loaded_segments 0xa2078%Z 106%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_list_close : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa2220%Z 26%nat TEmpty.
Lemma t_bsf_list_close_ok : table_ok Plain.M.loaded_segments t_bsf_list_close.
Proof.
  assert (E : t_bsf_list_close = build_table Plain.M.loaded_segments 0xa2220%Z 26%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_list_flush : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa2288%Z 36%nat TEmpty.
Lemma t_bsf_list_flush_ok : table_ok Plain.M.loaded_segments t_bsf_list_flush.
Proof.
  assert (E : t_bsf_list_flush = build_table Plain.M.loaded_segments 0xa2288%Z 36%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsf_list_item_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa2318%Z 66%nat TEmpty.
Lemma t_bsf_list_item_name_ok : table_ok Plain.M.loaded_segments t_bsf_list_item_name.
Proof.
  assert (E : t_bsf_list_item_name = build_table Plain.M.loaded_segments 0xa2318%Z 66%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bsf_get_by_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa2420%Z 38%nat TEmpty.
Lemma t_av_bsf_get_by_name_ok : table_ok Plain.M.loaded_segments t_av_bsf_get_by_name.
Proof.
  assert (E : t_av_bsf_get_by_name = build_table Plain.M.loaded_segments 0xa2420%Z 38%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_bsf_child_class_iterate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0xa24b8%Z 18%nat TEmpty.
Lemma t_ff_bsf_child_class_iterate_ok : table_ok Plain.M.loaded_segments t_ff_bsf_child_class_iterate.
Proof.
  assert (E : t_ff_bsf_child_class_iterate = build_table Plain.M.loaded_segments 0xa24b8%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parser_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x142f8c%Z 65%nat TEmpty.
Lemma t_av_parser_init_ok : table_ok Plain.M.loaded_segments t_av_parser_init.
Proof.
  assert (E : t_av_parser_init = build_table Plain.M.loaded_segments 0x142f8c%Z 65%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parser_parse2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x143150%Z 200%nat TEmpty.
Lemma t_av_parser_parse2_ok : table_ok Plain.M.loaded_segments t_av_parser_parse2.
Proof.
  assert (E : t_av_parser_parse2 = build_table Plain.M.loaded_segments 0x143150%Z 200%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parser_close : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x143470%Z 18%nat TEmpty.
Lemma t_av_parser_close_ok : table_ok Plain.M.loaded_segments t_av_parser_close.
Proof.
  assert (E : t_av_parser_close = build_table Plain.M.loaded_segments 0x143470%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parser_iterate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x143798%Z 14%nat TEmpty.
Lemma t_av_parser_iterate_ok : table_ok Plain.M.loaded_segments t_av_parser_iterate.
Proof.
  assert (E : t_av_parser_iterate = build_table Plain.M.loaded_segments 0x143798%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_progress_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x18ad30%Z 13%nat TEmpty.
Lemma t_ff_thread_progress_init_ok : table_ok Plain.M.loaded_segments t_ff_thread_progress_init.
Proof.
  assert (E : t_ff_thread_progress_init = build_table Plain.M.loaded_segments 0x18ad30%Z 13%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_progress_destroy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x18ad64%Z 3%nat TEmpty.
Lemma t_ff_thread_progress_destroy_ok : table_ok Plain.M.loaded_segments t_ff_thread_progress_destroy.
Proof.
  assert (E : t_ff_thread_progress_destroy = build_table Plain.M.loaded_segments 0x18ad64%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
