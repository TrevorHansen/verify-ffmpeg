(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 26 functions, 1977 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_bprint_finalize: av_bprint_finalize, 43 instructions at 0x81b90, libavutil/bprint.c:235-257
    t_av_malloc: av_malloc, 39 instructions at 0x81c3c, libavutil/mem.c:194-251
    t_av_realloc: av_realloc, 9 instructions at 0x81cd8, libavutil/mem.c:256-272
    t_av_free: av_free, 2 instructions at 0x81d78, libavutil/mem.c:349-349
    t_av_freep: av_freep, 33 instructions at 0x81f34, libavutil/mem.c:349-358
    t_av_malloc_array: av_malloc_array, 43 instructions at 0x81fb8, libavutil/mem.c:180-316
    t_av_realloc_array: av_realloc_array, 12 instructions at 0x82064, libavutil/mem.c:180-324
    t_av_mallocz: av_mallocz, 48 instructions at 0x821e0, libavutil/mem.c:195-367
    t_av_calloc: av_calloc, 50 instructions at 0x822a0, libavutil/mem.c:180-376
    t_av_strdup: av_strdup, 33 instructions at 0x82368, libavutil/mem.c:256-387
    t_av_memdup: av_memdup, 54 instructions at 0x823ec, libavutil/mem.c:195-416
    t_av_dynarray_add_nofree: av_dynarray_add_nofree, 103 instructions at 0x824c4, libavutil/mem.c:256-431
    t_av_dynarray2_add: av_dynarray2_add, 101 instructions at 0x82660, libavutil/mem.c:256-462
    t_av_gettime: av_gettime, 15 instructions at 0x82c40, libavutil/time.c:41-45
    t_av_channel_name_bprint: av_channel_name_bprint, 38 instructions at 0x82c7c, libavutil/channel_layout.c:89-102
    t_av_channel_from_string: av_channel_from_string, 89 instructions at 0x82d14, libavutil/channel_layout.c:154-183
    t_av_channel_layout_from_mask: av_channel_layout_from_mask, 48 instructions at 0x82e78, libavutil/channel_layout.c:258-266,libavutil/common.h:437-451
    t_av_channel_layout_from_string: av_channel_layout_from_string, 435 instructions at 0x82f38, libavutil/channel_layout.c:271-853
    t_av_channel_layout_uninit: av_channel_layout_uninit, 16 instructions at 0x83604, libavutil/channel_layout.c:446-450
    t_av_channel_layout_channel_from_index: av_channel_layout_channel_from_index, 79 instructions at 0x83644, libavutil/channel_layout.c:678-703,libavutil/common.h:437-451
    t_av_channel_layout_copy: av_channel_layout_copy, 43 instructions at 0x837c8, libavutil/channel_layout.c:447-463
    t_av_channel_layout_ambisonic_order: av_channel_layout_ambisonic_order, 119 instructions at 0x83874, libavutil/channel_layout.c:489-528,libavutil/common.h:437-451
    t_av_channel_layout_describe_bprint: av_channel_layout_describe_bprint, 218 instructions at 0x83a50, libavutil/channel_layout.c:468-654,libavutil/common.h:437-451
    t_try_describe_ambisonic: try_describe_ambisonic, 169 instructions at 0x83db8, libavutil/channel_layout.c:468-600,libavutil/common.h:437-451
    t_av_channel_layout_describe: av_channel_layout_describe, 26 instructions at 0x8405c, libavutil/channel_layout.c:662-673
    t_av_channel_layout_check: av_channel_layout_check, 112 instructions at 0x840c4, libavutil/channel_layout.c:789-811,libavutil/common.h:437-451
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_bprint_finalize : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81b90%Z 43%nat TEmpty.
Lemma t_av_bprint_finalize_ok : table_ok Plain.M.loaded_segments t_av_bprint_finalize.
Proof.
  assert (E : t_av_bprint_finalize = build_table Plain.M.loaded_segments 0x81b90%Z 43%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_malloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81c3c%Z 39%nat TEmpty.
Lemma t_av_malloc_ok : table_ok Plain.M.loaded_segments t_av_malloc.
Proof.
  assert (E : t_av_malloc = build_table Plain.M.loaded_segments 0x81c3c%Z 39%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_realloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81cd8%Z 9%nat TEmpty.
Lemma t_av_realloc_ok : table_ok Plain.M.loaded_segments t_av_realloc.
Proof.
  assert (E : t_av_realloc = build_table Plain.M.loaded_segments 0x81cd8%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81d78%Z 2%nat TEmpty.
Lemma t_av_free_ok : table_ok Plain.M.loaded_segments t_av_free.
Proof.
  assert (E : t_av_free = build_table Plain.M.loaded_segments 0x81d78%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_freep : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81f34%Z 33%nat TEmpty.
Lemma t_av_freep_ok : table_ok Plain.M.loaded_segments t_av_freep.
Proof.
  assert (E : t_av_freep = build_table Plain.M.loaded_segments 0x81f34%Z 33%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_malloc_array : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81fb8%Z 43%nat TEmpty.
Lemma t_av_malloc_array_ok : table_ok Plain.M.loaded_segments t_av_malloc_array.
Proof.
  assert (E : t_av_malloc_array = build_table Plain.M.loaded_segments 0x81fb8%Z 43%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_realloc_array : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82064%Z 12%nat TEmpty.
Lemma t_av_realloc_array_ok : table_ok Plain.M.loaded_segments t_av_realloc_array.
Proof.
  assert (E : t_av_realloc_array = build_table Plain.M.loaded_segments 0x82064%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_mallocz : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x821e0%Z 48%nat TEmpty.
Lemma t_av_mallocz_ok : table_ok Plain.M.loaded_segments t_av_mallocz.
Proof.
  assert (E : t_av_mallocz = build_table Plain.M.loaded_segments 0x821e0%Z 48%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_calloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x822a0%Z 50%nat TEmpty.
Lemma t_av_calloc_ok : table_ok Plain.M.loaded_segments t_av_calloc.
Proof.
  assert (E : t_av_calloc = build_table Plain.M.loaded_segments 0x822a0%Z 50%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strdup : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82368%Z 33%nat TEmpty.
Lemma t_av_strdup_ok : table_ok Plain.M.loaded_segments t_av_strdup.
Proof.
  assert (E : t_av_strdup = build_table Plain.M.loaded_segments 0x82368%Z 33%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_memdup : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x823ec%Z 54%nat TEmpty.
Lemma t_av_memdup_ok : table_ok Plain.M.loaded_segments t_av_memdup.
Proof.
  assert (E : t_av_memdup = build_table Plain.M.loaded_segments 0x823ec%Z 54%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dynarray_add_nofree : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x824c4%Z 103%nat TEmpty.
Lemma t_av_dynarray_add_nofree_ok : table_ok Plain.M.loaded_segments t_av_dynarray_add_nofree.
Proof.
  assert (E : t_av_dynarray_add_nofree = build_table Plain.M.loaded_segments 0x824c4%Z 103%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dynarray2_add : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82660%Z 101%nat TEmpty.
Lemma t_av_dynarray2_add_ok : table_ok Plain.M.loaded_segments t_av_dynarray2_add.
Proof.
  assert (E : t_av_dynarray2_add = build_table Plain.M.loaded_segments 0x82660%Z 101%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_gettime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82c40%Z 15%nat TEmpty.
Lemma t_av_gettime_ok : table_ok Plain.M.loaded_segments t_av_gettime.
Proof.
  assert (E : t_av_gettime = build_table Plain.M.loaded_segments 0x82c40%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_name_bprint : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82c7c%Z 38%nat TEmpty.
Lemma t_av_channel_name_bprint_ok : table_ok Plain.M.loaded_segments t_av_channel_name_bprint.
Proof.
  assert (E : t_av_channel_name_bprint = build_table Plain.M.loaded_segments 0x82c7c%Z 38%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_from_string : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82d14%Z 89%nat TEmpty.
Lemma t_av_channel_from_string_ok : table_ok Plain.M.loaded_segments t_av_channel_from_string.
Proof.
  assert (E : t_av_channel_from_string = build_table Plain.M.loaded_segments 0x82d14%Z 89%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_from_mask : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82e78%Z 48%nat TEmpty.
Lemma t_av_channel_layout_from_mask_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_from_mask.
Proof.
  assert (E : t_av_channel_layout_from_mask = build_table Plain.M.loaded_segments 0x82e78%Z 48%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_from_string : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x82f38%Z 435%nat TEmpty.
Lemma t_av_channel_layout_from_string_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_from_string.
Proof.
  assert (E : t_av_channel_layout_from_string = build_table Plain.M.loaded_segments 0x82f38%Z 435%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_uninit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x83604%Z 16%nat TEmpty.
Lemma t_av_channel_layout_uninit_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_uninit.
Proof.
  assert (E : t_av_channel_layout_uninit = build_table Plain.M.loaded_segments 0x83604%Z 16%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_channel_from_index : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x83644%Z 79%nat TEmpty.
Lemma t_av_channel_layout_channel_from_index_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_channel_from_index.
Proof.
  assert (E : t_av_channel_layout_channel_from_index = build_table Plain.M.loaded_segments 0x83644%Z 79%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x837c8%Z 43%nat TEmpty.
Lemma t_av_channel_layout_copy_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_copy.
Proof.
  assert (E : t_av_channel_layout_copy = build_table Plain.M.loaded_segments 0x837c8%Z 43%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_ambisonic_order : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x83874%Z 119%nat TEmpty.
Lemma t_av_channel_layout_ambisonic_order_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_ambisonic_order.
Proof.
  assert (E : t_av_channel_layout_ambisonic_order = build_table Plain.M.loaded_segments 0x83874%Z 119%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_describe_bprint : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x83a50%Z 218%nat TEmpty.
Lemma t_av_channel_layout_describe_bprint_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_describe_bprint.
Proof.
  assert (E : t_av_channel_layout_describe_bprint = build_table Plain.M.loaded_segments 0x83a50%Z 218%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_try_describe_ambisonic : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x83db8%Z 169%nat TEmpty.
Lemma t_try_describe_ambisonic_ok : table_ok Plain.M.loaded_segments t_try_describe_ambisonic.
Proof.
  assert (E : t_try_describe_ambisonic = build_table Plain.M.loaded_segments 0x83db8%Z 169%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_describe : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8405c%Z 26%nat TEmpty.
Lemma t_av_channel_layout_describe_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_describe.
Proof.
  assert (E : t_av_channel_layout_describe = build_table Plain.M.loaded_segments 0x8405c%Z 26%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_check : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x840c4%Z 112%nat TEmpty.
Lemma t_av_channel_layout_check_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_check.
Proof.
  assert (E : t_av_channel_layout_check = build_table Plain.M.loaded_segments 0x840c4%Z 112%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
