(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 19 functions, 1984 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_ff_decode_receive_frame: ff_decode_receive_frame, 116 instructions at 0x99a30, libavcodec/decode.c:770-850
    t_avcodec_decode_subtitle2: avcodec_decode_subtitle2, 354 instructions at 0x99c00, libavcodec/decode.c:854-1008
    t_avcodec_default_get_format: avcodec_default_get_format, 111 instructions at 0x9a188, libavcodec/decode.c:1012-1071
    t_ff_hwaccel_uninit: ff_hwaccel_uninit, 19 instructions at 0x9a344, libavcodec/decode.c:1222-1230
    t_fill_frame_props: fill_frame_props, 92 instructions at 0x9a390, libavcodec/decode.c:582-611
    t_ff_decode_preinit: ff_decode_preinit, 278 instructions at 0x9a500, libavcodec/decode.c:191-2165,./libavutil/refstruct.h:265-265,./libavutil/error.h:114-114
    t_progress_frame_pool_init_cb: progress_frame_pool_init_cb, 18 instructions at 0x9a998, libavcodec/decode.c:2001-2015
    t_progress_frame_pool_reset_cb: progress_frame_pool_reset_cb, 9 instructions at 0x9a9e0, libavcodec/threadprogress.h:74-74,libavcodec/decode.c:2022-2022
    t_progress_frame_pool_free_entry_cb: progress_frame_pool_free_entry_cb, 11 instructions at 0x9aa04, libavcodec/decode.c:2026-2030
    t_ff_decode_flush_buffers: ff_decode_flush_buffers, 22 instructions at 0x9aa30, libavcodec/decode.c:2372-2389
    t_ff_decode_internal_alloc: ff_decode_internal_alloc, 2 instructions at 0x9aa88, libavcodec/decode.c:2393-2393
    t_ff_decode_internal_sync: ff_decode_internal_sync, 7 instructions at 0x9aa90, libavcodec/decode.c:2398-2410
    t_ff_decode_internal_uninit: ff_decode_internal_uninit, 1 instructions at 0x9aaac, libavcodec/decode.c:2420-2420
    t_ff_thread_receive_frame: ff_thread_receive_frame, 357 instructions at 0x9aab0, libavcodec/pthread_frame.c:161-620
    t_async_unlock: async_unlock, 34 instructions at 0x9b068, libavcodec/pthread_frame.c:169-174
    t_update_context_from_thread: update_context_from_thread, 210 instructions at 0x9b0f0, libavcodec/pthread_frame.c:344-452
    t_ff_thread_finish_setup: ff_thread_finish_setup, 123 instructions at 0x9b438, libavcodec/pthread_frame.c:156-709
    t_ff_frame_thread_free: ff_frame_thread_free, 149 instructions at 0x9b624, libavcodec/pthread_frame.c:745-810
    t_park_frame_worker_threads: park_frame_worker_threads, 71 instructions at 0x9b878, libavcodec/pthread_frame.c:161-725
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_ff_decode_receive_frame : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x99a30%Z 116%nat TEmpty.
Lemma t_ff_decode_receive_frame_ok : table_ok Plain.M.loaded_segments t_ff_decode_receive_frame.
Proof.
  assert (E : t_ff_decode_receive_frame = build_table Plain.M.loaded_segments 0x99a30%Z 116%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_decode_subtitle2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x99c00%Z 354%nat TEmpty.
Lemma t_avcodec_decode_subtitle2_ok : table_ok Plain.M.loaded_segments t_avcodec_decode_subtitle2.
Proof.
  assert (E : t_avcodec_decode_subtitle2 = build_table Plain.M.loaded_segments 0x99c00%Z 354%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avcodec_default_get_format : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9a188%Z 111%nat TEmpty.
Lemma t_avcodec_default_get_format_ok : table_ok Plain.M.loaded_segments t_avcodec_default_get_format.
Proof.
  assert (E : t_avcodec_default_get_format = build_table Plain.M.loaded_segments 0x9a188%Z 111%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_hwaccel_uninit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9a344%Z 19%nat TEmpty.
Lemma t_ff_hwaccel_uninit_ok : table_ok Plain.M.loaded_segments t_ff_hwaccel_uninit.
Proof.
  assert (E : t_ff_hwaccel_uninit = build_table Plain.M.loaded_segments 0x9a344%Z 19%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fill_frame_props : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9a390%Z 92%nat TEmpty.
Lemma t_fill_frame_props_ok : table_ok Plain.M.loaded_segments t_fill_frame_props.
Proof.
  assert (E : t_fill_frame_props = build_table Plain.M.loaded_segments 0x9a390%Z 92%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_preinit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9a500%Z 294%nat TEmpty.
Lemma t_ff_decode_preinit_ok : table_ok Plain.M.loaded_segments t_ff_decode_preinit.
Proof.
  assert (E : t_ff_decode_preinit = build_table Plain.M.loaded_segments 0x9a500%Z 294%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_progress_frame_pool_init_cb : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9a998%Z 18%nat TEmpty.
Lemma t_progress_frame_pool_init_cb_ok : table_ok Plain.M.loaded_segments t_progress_frame_pool_init_cb.
Proof.
  assert (E : t_progress_frame_pool_init_cb = build_table Plain.M.loaded_segments 0x9a998%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_progress_frame_pool_reset_cb : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9a9e0%Z 9%nat TEmpty.
Lemma t_progress_frame_pool_reset_cb_ok : table_ok Plain.M.loaded_segments t_progress_frame_pool_reset_cb.
Proof.
  assert (E : t_progress_frame_pool_reset_cb = build_table Plain.M.loaded_segments 0x9a9e0%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_progress_frame_pool_free_entry_cb : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9aa04%Z 11%nat TEmpty.
Lemma t_progress_frame_pool_free_entry_cb_ok : table_ok Plain.M.loaded_segments t_progress_frame_pool_free_entry_cb.
Proof.
  assert (E : t_progress_frame_pool_free_entry_cb = build_table Plain.M.loaded_segments 0x9aa04%Z 11%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_flush_buffers : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9aa30%Z 22%nat TEmpty.
Lemma t_ff_decode_flush_buffers_ok : table_ok Plain.M.loaded_segments t_ff_decode_flush_buffers.
Proof.
  assert (E : t_ff_decode_flush_buffers = build_table Plain.M.loaded_segments 0x9aa30%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_internal_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9aa88%Z 2%nat TEmpty.
Lemma t_ff_decode_internal_alloc_ok : table_ok Plain.M.loaded_segments t_ff_decode_internal_alloc.
Proof.
  assert (E : t_ff_decode_internal_alloc = build_table Plain.M.loaded_segments 0x9aa88%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_internal_sync : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9aa90%Z 7%nat TEmpty.
Lemma t_ff_decode_internal_sync_ok : table_ok Plain.M.loaded_segments t_ff_decode_internal_sync.
Proof.
  assert (E : t_ff_decode_internal_sync = build_table Plain.M.loaded_segments 0x9aa90%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_decode_internal_uninit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9aaac%Z 1%nat TEmpty.
Lemma t_ff_decode_internal_uninit_ok : table_ok Plain.M.loaded_segments t_ff_decode_internal_uninit.
Proof.
  assert (E : t_ff_decode_internal_uninit = build_table Plain.M.loaded_segments 0x9aaac%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_receive_frame : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9aab0%Z 366%nat TEmpty.
Lemma t_ff_thread_receive_frame_ok : table_ok Plain.M.loaded_segments t_ff_thread_receive_frame.
Proof.
  assert (E : t_ff_thread_receive_frame = build_table Plain.M.loaded_segments 0x9aab0%Z 366%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_async_unlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9b068%Z 34%nat TEmpty.
Lemma t_async_unlock_ok : table_ok Plain.M.loaded_segments t_async_unlock.
Proof.
  assert (E : t_async_unlock = build_table Plain.M.loaded_segments 0x9b068%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_update_context_from_thread : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9b0f0%Z 210%nat TEmpty.
Lemma t_update_context_from_thread_ok : table_ok Plain.M.loaded_segments t_update_context_from_thread.
Proof.
  assert (E : t_update_context_from_thread = build_table Plain.M.loaded_segments 0x9b0f0%Z 210%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_thread_finish_setup : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9b438%Z 123%nat TEmpty.
Lemma t_ff_thread_finish_setup_ok : table_ok Plain.M.loaded_segments t_ff_thread_finish_setup.
Proof.
  assert (E : t_ff_thread_finish_setup = build_table Plain.M.loaded_segments 0x9b438%Z 123%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_frame_thread_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9b624%Z 149%nat TEmpty.
Lemma t_ff_frame_thread_free_ok : table_ok Plain.M.loaded_segments t_ff_frame_thread_free.
Proof.
  assert (E : t_ff_frame_thread_free = build_table Plain.M.loaded_segments 0x9b624%Z 149%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_park_frame_worker_threads : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9b878%Z 71%nat TEmpty.
Lemma t_park_frame_worker_threads_ok : table_ok Plain.M.loaded_segments t_park_frame_worker_threads.
Proof.
  assert (E : t_park_frame_worker_threads = build_table Plain.M.loaded_segments 0x9b878%Z 71%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
