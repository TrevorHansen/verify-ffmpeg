(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 34 functions, 2183 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_decoded_frames_free: decoded_frames_free, 27 instructions at 0x9b994, libavcodec/pthread_frame.c:226-232
    t_ff_frame_thread_init: ff_frame_thread_init, 95 instructions at 0x9ba00, libavcodec/pthread_frame.c:921-981
    t_init_thread: init_thread, 164 instructions at 0x9bb7c, libavcodec/pthread_frame.c:816-918
    t_ff_thread_flush: ff_thread_flush, 51 instructions at 0x9be0c, libavcodec/pthread_frame.c:984-1010
    t_decoded_frames_flush: decoded_frames_flush, 25 instructions at 0x9bed8, libavcodec/pthread_frame.c:219-223
    t_ff_thread_get_packet: ff_thread_get_packet, 23 instructions at 0x9bf3c, libavcodec/pthread_frame.c:1107-1115
    t_frame_worker_thread: frame_worker_thread, 247 instructions at 0x9bf98, libavcodec/pthread_frame.c:156-332,./libavutil/thread.h:221-221
    t_av_packet_alloc: av_packet_alloc, 24 instructions at 0x9c374, libavcodec/packet.c:55-72
    t_av_packet_free: av_packet_free, 56 instructions at 0x9c3d4, libavcodec/packet.c:55-439
    t_av_packet_unref: av_packet_unref, 43 instructions at 0x9c4b4, libavcodec/packet.c:55-441
    t_av_new_packet: av_new_packet, 49 instructions at 0x9c560, libavcodec/packet.c:55-111
    t_av_packet_new_side_data: av_packet_new_side_data, 68 instructions at 0x9c8c4, libavcodec/packet.c:201-250
    t_av_packet_get_side_data: av_packet_get_side_data, 18 instructions at 0x9c9d4, libavcodec/packet.c:254-267
    t_av_packet_copy_props: av_packet_copy_props, 94 instructions at 0x9ca48, libavcodec/packet.c:191-433
    t_av_packet_ref: av_packet_ref, 95 instructions at 0x9cbc0, libavcodec/packet.c:55-477
    t_av_packet_move_ref: av_packet_move_ref, 24 instructions at 0x9cdd4, libavcodec/packet.c:55-496
    t_av_packet_make_refcounted: av_packet_make_refcounted, 45 instructions at 0x9ce34, libavcodec/packet.c:86-515
    t_av_packet_side_data_get: av_packet_side_data_get, 8 instructions at 0x9d058, libavcodec/packet.c:574-579
    t_av_packet_side_data_new: av_packet_side_data_new, 85 instructions at 0x9d190, libavcodec/packet.c:585-641
    t_av_packet_side_data_free: av_packet_side_data_free, 29 instructions at 0x9d388, libavcodec/packet.c:660-669
    t_ff_thread_init: ff_thread_init, 24 instructions at 0x9dac8, libavcodec/pthread.c:73-82
    t_validate_thread_parameters: validate_thread_parameters, 45 instructions at 0x9db28, libavcodec/pthread.c:51-70
    t_ff_thread_free: ff_thread_free, 6 instructions at 0x9dbdc, libavcodec/pthread.c:86-89
    t_ff_pthread_free: ff_pthread_free, 46 instructions at 0x9dbf4, libavcodec/pthread.c:93-103
    t_ff_pthread_init: ff_pthread_init, 45 instructions at 0x9dcac, libavcodec/pthread.c:106-126
    t_ff_slice_thread_free: ff_slice_thread_free, 13 instructions at 0x9dd60, libavcodec/pthread_slice.c:73-78
    t_thread_execute: thread_execute, 25 instructions at 0x9dd94, libavcodec/pthread_slice.c:85-98
    t_ff_slice_thread_init: ff_slice_thread_init, 74 instructions at 0x9ddf8, libavcodec/pthread_slice.c:116-154
    t_main_function: main_function, 10 instructions at 0x9df20, libavcodec/pthread_slice.c:51-55
    t_worker_func: worker_func, 33 instructions at 0x9df48, libavcodec/pthread_slice.c:59-69
    t_thread_execute2: thread_execute2, 28 instructions at 0x9dfcc, libavcodec/pthread_slice.c:85-104
    t_avcodec_default_execute: avcodec_default_execute, 39 instructions at 0x9e818, libavcodec/avcodec.c:78-85
    t_avcodec_default_execute2: avcodec_default_execute2, 40 instructions at 0x9e8b4, libavcodec/avcodec.c:92-98
    t_avcodec_open2: avcodec_open2, 485 instructions at 0x9e954, libavcodec/avcodec.c:105-705,libavcodec/codec_internal.h:337-347
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_decoded_frames_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9b994%Z 27%nat TEmpty.
Lemma t_decoded_frames_free_ok : table_ok Plain.M.loaded_segments t_decoded_frames_free.
Proof.
  assert (E : t_decoded_frames_free = build_table Plain.M.loaded_segments 0x9b994%Z 27%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_frame_thread_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9ba00%Z 95%nat TEmpty.
Lemma t_ff_frame_thread_init_ok : table_ok Plain.M.loaded_segments t_ff_frame_thread_init.
Proof.
  assert (E : t_ff_frame_thread_init = build_table Plain.M.loaded_segments 0x9ba00%Z 95%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_init_thread : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9bb7c%Z 164%nat TEmpty.
Lemma t_init_thread_ok : table_ok Plain.M.loaded_segments t_init_thread.
Proof.
  assert (E : t_init_thread = build_table Plain.M.loaded_segments 0x9bb7c%Z 164%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_flush : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9be0c%Z 51%nat TEmpty.
Lemma t_ff_thread_flush_ok : table_ok Plain.M.loaded_segments t_ff_thread_flush.
Proof.
  assert (E : t_ff_thread_flush = build_table Plain.M.loaded_segments 0x9be0c%Z 51%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_decoded_frames_flush : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9bed8%Z 25%nat TEmpty.
Lemma t_decoded_frames_flush_ok : table_ok Plain.M.loaded_segments t_decoded_frames_flush.
Proof.
  assert (E : t_decoded_frames_flush = build_table Plain.M.loaded_segments 0x9bed8%Z 25%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_get_packet : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9bf3c%Z 23%nat TEmpty.
Lemma t_ff_thread_get_packet_ok : table_ok Plain.M.loaded_segments t_ff_thread_get_packet.
Proof.
  assert (E : t_ff_thread_get_packet = build_table Plain.M.loaded_segments 0x9bf3c%Z 23%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_frame_worker_thread : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9bf98%Z 247%nat TEmpty.
Lemma t_frame_worker_thread_ok : table_ok Plain.M.loaded_segments t_frame_worker_thread.
Proof.
  assert (E : t_frame_worker_thread = build_table Plain.M.loaded_segments 0x9bf98%Z 247%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9c374%Z 24%nat TEmpty.
Lemma t_av_packet_alloc_ok : table_ok Plain.M.loaded_segments t_av_packet_alloc.
Proof.
  assert (E : t_av_packet_alloc = build_table Plain.M.loaded_segments 0x9c374%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9c3d4%Z 56%nat TEmpty.
Lemma t_av_packet_free_ok : table_ok Plain.M.loaded_segments t_av_packet_free.
Proof.
  assert (E : t_av_packet_free = build_table Plain.M.loaded_segments 0x9c3d4%Z 56%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_unref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9c4b4%Z 43%nat TEmpty.
Lemma t_av_packet_unref_ok : table_ok Plain.M.loaded_segments t_av_packet_unref.
Proof.
  assert (E : t_av_packet_unref = build_table Plain.M.loaded_segments 0x9c4b4%Z 43%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_new_packet : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9c560%Z 49%nat TEmpty.
Lemma t_av_new_packet_ok : table_ok Plain.M.loaded_segments t_av_new_packet.
Proof.
  assert (E : t_av_new_packet = build_table Plain.M.loaded_segments 0x9c560%Z 49%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_new_side_data : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9c8c4%Z 68%nat TEmpty.
Lemma t_av_packet_new_side_data_ok : table_ok Plain.M.loaded_segments t_av_packet_new_side_data.
Proof.
  assert (E : t_av_packet_new_side_data = build_table Plain.M.loaded_segments 0x9c8c4%Z 68%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_get_side_data : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9c9d4%Z 18%nat TEmpty.
Lemma t_av_packet_get_side_data_ok : table_ok Plain.M.loaded_segments t_av_packet_get_side_data.
Proof.
  assert (E : t_av_packet_get_side_data = build_table Plain.M.loaded_segments 0x9c9d4%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_copy_props : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9ca48%Z 94%nat TEmpty.
Lemma t_av_packet_copy_props_ok : table_ok Plain.M.loaded_segments t_av_packet_copy_props.
Proof.
  assert (E : t_av_packet_copy_props = build_table Plain.M.loaded_segments 0x9ca48%Z 94%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_ref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9cbc0%Z 95%nat TEmpty.
Lemma t_av_packet_ref_ok : table_ok Plain.M.loaded_segments t_av_packet_ref.
Proof.
  assert (E : t_av_packet_ref = build_table Plain.M.loaded_segments 0x9cbc0%Z 95%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_move_ref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9cdd4%Z 24%nat TEmpty.
Lemma t_av_packet_move_ref_ok : table_ok Plain.M.loaded_segments t_av_packet_move_ref.
Proof.
  assert (E : t_av_packet_move_ref = build_table Plain.M.loaded_segments 0x9cdd4%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_make_refcounted : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9ce34%Z 45%nat TEmpty.
Lemma t_av_packet_make_refcounted_ok : table_ok Plain.M.loaded_segments t_av_packet_make_refcounted.
Proof.
  assert (E : t_av_packet_make_refcounted = build_table Plain.M.loaded_segments 0x9ce34%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_side_data_get : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9d058%Z 8%nat TEmpty.
Lemma t_av_packet_side_data_get_ok : table_ok Plain.M.loaded_segments t_av_packet_side_data_get.
Proof.
  assert (E : t_av_packet_side_data_get = build_table Plain.M.loaded_segments 0x9d058%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_side_data_new : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9d190%Z 85%nat TEmpty.
Lemma t_av_packet_side_data_new_ok : table_ok Plain.M.loaded_segments t_av_packet_side_data_new.
Proof.
  assert (E : t_av_packet_side_data_new = build_table Plain.M.loaded_segments 0x9d190%Z 85%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_packet_side_data_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9d388%Z 29%nat TEmpty.
Lemma t_av_packet_side_data_free_ok : table_ok Plain.M.loaded_segments t_av_packet_side_data_free.
Proof.
  assert (E : t_av_packet_side_data_free = build_table Plain.M.loaded_segments 0x9d388%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dac8%Z 24%nat TEmpty.
Lemma t_ff_thread_init_ok : table_ok Plain.M.loaded_segments t_ff_thread_init.
Proof.
  assert (E : t_ff_thread_init = build_table Plain.M.loaded_segments 0x9dac8%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_validate_thread_parameters : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9db28%Z 45%nat TEmpty.
Lemma t_validate_thread_parameters_ok : table_ok Plain.M.loaded_segments t_validate_thread_parameters.
Proof.
  assert (E : t_validate_thread_parameters = build_table Plain.M.loaded_segments 0x9db28%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dbdc%Z 6%nat TEmpty.
Lemma t_ff_thread_free_ok : table_ok Plain.M.loaded_segments t_ff_thread_free.
Proof.
  assert (E : t_ff_thread_free = build_table Plain.M.loaded_segments 0x9dbdc%Z 6%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_pthread_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dbf4%Z 46%nat TEmpty.
Lemma t_ff_pthread_free_ok : table_ok Plain.M.loaded_segments t_ff_pthread_free.
Proof.
  assert (E : t_ff_pthread_free = build_table Plain.M.loaded_segments 0x9dbf4%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_pthread_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dcac%Z 45%nat TEmpty.
Lemma t_ff_pthread_init_ok : table_ok Plain.M.loaded_segments t_ff_pthread_init.
Proof.
  assert (E : t_ff_pthread_init = build_table Plain.M.loaded_segments 0x9dcac%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_slice_thread_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dd60%Z 13%nat TEmpty.
Lemma t_ff_slice_thread_free_ok : table_ok Plain.M.loaded_segments t_ff_slice_thread_free.
Proof.
  assert (E : t_ff_slice_thread_free = build_table Plain.M.loaded_segments 0x9dd60%Z 13%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_thread_execute : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dd94%Z 25%nat TEmpty.
Lemma t_thread_execute_ok : table_ok Plain.M.loaded_segments t_thread_execute.
Proof.
  assert (E : t_thread_execute = build_table Plain.M.loaded_segments 0x9dd94%Z 25%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_slice_thread_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9ddf8%Z 74%nat TEmpty.
Lemma t_ff_slice_thread_init_ok : table_ok Plain.M.loaded_segments t_ff_slice_thread_init.
Proof.
  assert (E : t_ff_slice_thread_init = build_table Plain.M.loaded_segments 0x9ddf8%Z 74%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_main_function : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9df20%Z 10%nat TEmpty.
Lemma t_main_function_ok : table_ok Plain.M.loaded_segments t_main_function.
Proof.
  assert (E : t_main_function = build_table Plain.M.loaded_segments 0x9df20%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_worker_func : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9df48%Z 33%nat TEmpty.
Lemma t_worker_func_ok : table_ok Plain.M.loaded_segments t_worker_func.
Proof.
  assert (E : t_worker_func = build_table Plain.M.loaded_segments 0x9df48%Z 33%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_thread_execute2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9dfcc%Z 28%nat TEmpty.
Lemma t_thread_execute2_ok : table_ok Plain.M.loaded_segments t_thread_execute2.
Proof.
  assert (E : t_thread_execute2 = build_table Plain.M.loaded_segments 0x9dfcc%Z 28%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_default_execute : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e818%Z 39%nat TEmpty.
Lemma t_avcodec_default_execute_ok : table_ok Plain.M.loaded_segments t_avcodec_default_execute.
Proof.
  assert (E : t_avcodec_default_execute = build_table Plain.M.loaded_segments 0x9e818%Z 39%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_default_execute2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e8b4%Z 40%nat TEmpty.
Lemma t_avcodec_default_execute2_ok : table_ok Plain.M.loaded_segments t_avcodec_default_execute2.
Proof.
  assert (E : t_avcodec_default_execute2 = build_table Plain.M.loaded_segments 0x9e8b4%Z 40%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_open2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e954%Z 485%nat TEmpty.
Lemma t_avcodec_open2_ok : table_ok Plain.M.loaded_segments t_avcodec_open2.
Proof.
  assert (E : t_avcodec_open2 = build_table Plain.M.loaded_segments 0x9e954%Z 485%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
