(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 11 functions, 840 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_frame_side_data_get_c: av_frame_side_data_get_c, 10 instructions at 0x96f50, libavutil/side_data.c:317-322
    t_av_refstruct_alloc_ext_c: av_refstruct_alloc_ext_c, 44 instructions at 0x96f78, libavutil/refstruct.c:87-119
    t_av_refstruct_unref: av_refstruct_unref, 57 instructions at 0x97028, libavutil/refstruct.c:73-139
    t_av_refstruct_replace: av_refstruct_replace, 81 instructions at 0x9712c, libavutil/refstruct.c:73-173
    t_av_refstruct_pool_alloc_ext_c: av_refstruct_pool_alloc_ext_c, 85 instructions at 0x9753c, libavutil/refstruct.c:87-404
    t_refstruct_pool_uninit: refstruct_pool_uninit, 35 instructions at 0x97690, libavutil/refstruct.c:87-351
    t_pool_unref: pool_unref, 25 instructions at 0x9771c, libavutil/refstruct.c:211-332
    t_avpriv_slicethread_create2: avpriv_slicethread_create2, 186 instructions at 0x9e03c, libavutil/slicethread.c:119-204
    t_avpriv_slicethread_free: avpriv_slicethread_free, 92 instructions at 0x9e324, libavutil/slicethread.c:248-279
    t_thread_worker: thread_worker, 94 instructions at 0x9e494, libavutil/slicethread.c:66-110
    t_avpriv_slicethread_execute2: avpriv_slicethread_execute2, 131 instructions at 0x9e60c, libavutil/slicethread.c:66-244
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_frame_side_data_get_c : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96f50%Z 10%nat TEmpty.
Lemma t_av_frame_side_data_get_c_ok : table_ok Plain.M.loaded_segments t_av_frame_side_data_get_c.
Proof.
  assert (E : t_av_frame_side_data_get_c = build_table Plain.M.loaded_segments 0x96f50%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_refstruct_alloc_ext_c : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96f78%Z 44%nat TEmpty.
Lemma t_av_refstruct_alloc_ext_c_ok : table_ok Plain.M.loaded_segments t_av_refstruct_alloc_ext_c.
Proof.
  assert (E : t_av_refstruct_alloc_ext_c = build_table Plain.M.loaded_segments 0x96f78%Z 44%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_refstruct_unref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97028%Z 57%nat TEmpty.
Lemma t_av_refstruct_unref_ok : table_ok Plain.M.loaded_segments t_av_refstruct_unref.
Proof.
  assert (E : t_av_refstruct_unref = build_table Plain.M.loaded_segments 0x97028%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_refstruct_replace : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9712c%Z 81%nat TEmpty.
Lemma t_av_refstruct_replace_ok : table_ok Plain.M.loaded_segments t_av_refstruct_replace.
Proof.
  assert (E : t_av_refstruct_replace = build_table Plain.M.loaded_segments 0x9712c%Z 81%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_refstruct_pool_alloc_ext_c : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9753c%Z 85%nat TEmpty.
Lemma t_av_refstruct_pool_alloc_ext_c_ok : table_ok Plain.M.loaded_segments t_av_refstruct_pool_alloc_ext_c.
Proof.
  assert (E : t_av_refstruct_pool_alloc_ext_c = build_table Plain.M.loaded_segments 0x9753c%Z 85%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_refstruct_pool_uninit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x97690%Z 35%nat TEmpty.
Lemma t_refstruct_pool_uninit_ok : table_ok Plain.M.loaded_segments t_refstruct_pool_uninit.
Proof.
  assert (E : t_refstruct_pool_uninit = build_table Plain.M.loaded_segments 0x97690%Z 35%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pool_unref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9771c%Z 25%nat TEmpty.
Lemma t_pool_unref_ok : table_ok Plain.M.loaded_segments t_pool_unref.
Proof.
  assert (E : t_pool_unref = build_table Plain.M.loaded_segments 0x9771c%Z 25%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avpriv_slicethread_create2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e03c%Z 186%nat TEmpty.
Lemma t_avpriv_slicethread_create2_ok : table_ok Plain.M.loaded_segments t_avpriv_slicethread_create2.
Proof.
  assert (E : t_avpriv_slicethread_create2 = build_table Plain.M.loaded_segments 0x9e03c%Z 186%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avpriv_slicethread_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e324%Z 92%nat TEmpty.
Lemma t_avpriv_slicethread_free_ok : table_ok Plain.M.loaded_segments t_avpriv_slicethread_free.
Proof.
  assert (E : t_avpriv_slicethread_free = build_table Plain.M.loaded_segments 0x9e324%Z 92%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_thread_worker : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e494%Z 94%nat TEmpty.
Lemma t_thread_worker_ok : table_ok Plain.M.loaded_segments t_thread_worker.
Proof.
  assert (E : t_thread_worker = build_table Plain.M.loaded_segments 0x9e494%Z 94%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avpriv_slicethread_execute2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9e60c%Z 131%nat TEmpty.
Lemma t_avpriv_slicethread_execute2_ok : table_ok Plain.M.loaded_segments t_avpriv_slicethread_execute2.
Proof.
  assert (E : t_avpriv_slicethread_execute2 = build_table Plain.M.loaded_segments 0x9e60c%Z 131%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
