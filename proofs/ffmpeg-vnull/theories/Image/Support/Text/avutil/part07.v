(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 9 functions, 3049 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_parse_primary: parse_primary, 684 instructions at 0x8b004, libavutil/eval.c:154-549
    t_strmatch: strmatch, 29 instructions at 0x8bab4, libavutil/eval.c:154-159
    t_etime: etime, 10 instructions at 0x8bb28, libavutil/eval.c:192-193
    t_ff_sfc64_init: ff_sfc64_init, 28 instructions at 0x8bb50, libavutil/sfc64.h:42-82
    t_av_get_random_seed: av_get_random_seed, 261 instructions at 0x8bbc0, libavutil/random_seed.c:57-204,libavutil/timer.h:77-78,libavutil/bswap.h:64-64
    t_avpriv_open: avpriv_open, 44 instructions at 0x8bfd4, libavutil/file_open.c:68-93
    t_avpriv_fopen_utf8: avpriv_fopen_utf8, 47 instructions at 0x8c084, libavutil/file_open.c:161-192
    t_av_sha_init: av_sha_init, 56 instructions at 0x8c140, libavutil/sha.c:276-313
    t_sha1_transform: sha1_transform, 1890 instructions at 0x8c220, libavutil/sha.c:66-155,libavutil/bswap.h:64-64
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_parse_primary : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8b004%Z 684%nat TEmpty.
Lemma t_parse_primary_ok : table_ok Plain.M.loaded_segments t_parse_primary.
Proof.
  assert (E : t_parse_primary = build_table Plain.M.loaded_segments 0x8b004%Z 684%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strmatch : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8bab4%Z 29%nat TEmpty.
Lemma t_strmatch_ok : table_ok Plain.M.loaded_segments t_strmatch.
Proof.
  assert (E : t_strmatch = build_table Plain.M.loaded_segments 0x8bab4%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_etime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8bb28%Z 10%nat TEmpty.
Lemma t_etime_ok : table_ok Plain.M.loaded_segments t_etime.
Proof.
  assert (E : t_etime = build_table Plain.M.loaded_segments 0x8bb28%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_sfc64_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8bb50%Z 28%nat TEmpty.
Lemma t_ff_sfc64_init_ok : table_ok Plain.M.loaded_segments t_ff_sfc64_init.
Proof.
  assert (E : t_ff_sfc64_init = build_table Plain.M.loaded_segments 0x8bb50%Z 28%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_random_seed : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8bbc0%Z 261%nat TEmpty.
Lemma t_av_get_random_seed_ok : table_ok Plain.M.loaded_segments t_av_get_random_seed.
Proof.
  assert (E : t_av_get_random_seed = build_table Plain.M.loaded_segments 0x8bbc0%Z 261%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avpriv_open : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8bfd4%Z 44%nat TEmpty.
Lemma t_avpriv_open_ok : table_ok Plain.M.loaded_segments t_avpriv_open.
Proof.
  assert (E : t_avpriv_open = build_table Plain.M.loaded_segments 0x8bfd4%Z 44%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_avpriv_fopen_utf8 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8c084%Z 47%nat TEmpty.
Lemma t_avpriv_fopen_utf8_ok : table_ok Plain.M.loaded_segments t_avpriv_fopen_utf8.
Proof.
  assert (E : t_avpriv_fopen_utf8 = build_table Plain.M.loaded_segments 0x8c084%Z 47%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_sha_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8c140%Z 56%nat TEmpty.
Lemma t_av_sha_init_ok : table_ok Plain.M.loaded_segments t_av_sha_init.
Proof.
  assert (E : t_av_sha_init = build_table Plain.M.loaded_segments 0x8c140%Z 56%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sha1_transform : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8c220%Z 1890%nat TEmpty.
Lemma t_sha1_transform_ok : table_ok Plain.M.loaded_segments t_sha1_transform.
Proof.
  assert (E : t_sha1_transform = build_table Plain.M.loaded_segments 0x8c220%Z 1890%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
