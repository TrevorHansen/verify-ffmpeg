(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 16 functions, 1984 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_fcntl: fcntl, 128 instructions at 0x1b5da0, no line table
    t___init_ssp: __init_ssp, 24 instructions at 0x1b5fa0, no line table
    t___stack_chk_fail: __stack_chk_fail (also __stack_chk_fail_local), 2 instructions at 0x1b6000, no line table
    t_open: open, 57 instructions at 0x1b6008, no line table
    t___syscall_ret: __syscall_ret, 14 instructions at 0x1b60ec, no line table
    t_prctl: prctl, 28 instructions at 0x1b6124, no line table
    t_iconv_open: iconv_open, 51 instructions at 0x1b6194, no line table
    t_find_charmap: find_charmap, 94 instructions at 0x1b6260, no line table
    t_iconv: iconv, 1336 instructions at 0x1b63d8, no line table
    t_uni_to_jis: uni_to_jis, 45 instructions at 0x1b78b8, no line table
    t_iconv_close: iconv_close, 9 instructions at 0x1b796c, no line table
    t_free: free, 1 instructions at 0x1b7990, no line table
    t___libc_calloc: __libc_calloc, 78 instructions at 0x1b7994, no line table
    t___libc_malloc: __libc_malloc, 1 instructions at 0x1b7acc, no line table
    t_malloc: malloc (also default_malloc), 1 instructions at 0x1b7ad0, no line table
    t___libc_free: __libc_free, 115 instructions at 0x1b7ad4, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_fcntl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5da0%Z 128%nat TEmpty.
Lemma t_fcntl_ok : table_ok Plain.M.loaded_segments t_fcntl.
Proof.
  assert (E : t_fcntl = build_table Plain.M.loaded_segments 0x1b5da0%Z 128%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___init_ssp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5fa0%Z 24%nat TEmpty.
Lemma t___init_ssp_ok : table_ok Plain.M.loaded_segments t___init_ssp.
Proof.
  assert (E : t___init_ssp = build_table Plain.M.loaded_segments 0x1b5fa0%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stack_chk_fail : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b6000%Z 2%nat TEmpty.
Lemma t___stack_chk_fail_ok : table_ok Plain.M.loaded_segments t___stack_chk_fail.
Proof.
  assert (E : t___stack_chk_fail = build_table Plain.M.loaded_segments 0x1b6000%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_open : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b6008%Z 57%nat TEmpty.
Lemma t_open_ok : table_ok Plain.M.loaded_segments t_open.
Proof.
  assert (E : t_open = build_table Plain.M.loaded_segments 0x1b6008%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___syscall_ret : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b60ec%Z 14%nat TEmpty.
Lemma t___syscall_ret_ok : table_ok Plain.M.loaded_segments t___syscall_ret.
Proof.
  assert (E : t___syscall_ret = build_table Plain.M.loaded_segments 0x1b60ec%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_prctl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b6124%Z 28%nat TEmpty.
Lemma t_prctl_ok : table_ok Plain.M.loaded_segments t_prctl.
Proof.
  assert (E : t_prctl = build_table Plain.M.loaded_segments 0x1b6124%Z 28%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_iconv_open : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b6194%Z 51%nat TEmpty.
Lemma t_iconv_open_ok : table_ok Plain.M.loaded_segments t_iconv_open.
Proof.
  assert (E : t_iconv_open = build_table Plain.M.loaded_segments 0x1b6194%Z 51%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_find_charmap : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b6260%Z 94%nat TEmpty.
Lemma t_find_charmap_ok : table_ok Plain.M.loaded_segments t_find_charmap.
Proof.
  assert (E : t_find_charmap = build_table Plain.M.loaded_segments 0x1b6260%Z 94%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_iconv : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b63d8%Z 1336%nat TEmpty.
Lemma t_iconv_ok : table_ok Plain.M.loaded_segments t_iconv.
Proof.
  assert (E : t_iconv = build_table Plain.M.loaded_segments 0x1b63d8%Z 1336%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_uni_to_jis : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b78b8%Z 45%nat TEmpty.
Lemma t_uni_to_jis_ok : table_ok Plain.M.loaded_segments t_uni_to_jis.
Proof.
  assert (E : t_uni_to_jis = build_table Plain.M.loaded_segments 0x1b78b8%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_iconv_close : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b796c%Z 9%nat TEmpty.
Lemma t_iconv_close_ok : table_ok Plain.M.loaded_segments t_iconv_close.
Proof.
  assert (E : t_iconv_close = build_table Plain.M.loaded_segments 0x1b796c%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7990%Z 1%nat TEmpty.
Lemma t_free_ok : table_ok Plain.M.loaded_segments t_free.
Proof.
  assert (E : t_free = build_table Plain.M.loaded_segments 0x1b7990%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___libc_calloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7994%Z 78%nat TEmpty.
Lemma t___libc_calloc_ok : table_ok Plain.M.loaded_segments t___libc_calloc.
Proof.
  assert (E : t___libc_calloc = build_table Plain.M.loaded_segments 0x1b7994%Z 78%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___libc_malloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7acc%Z 1%nat TEmpty.
Lemma t___libc_malloc_ok : table_ok Plain.M.loaded_segments t___libc_malloc.
Proof.
  assert (E : t___libc_malloc = build_table Plain.M.loaded_segments 0x1b7acc%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_malloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7ad0%Z 1%nat TEmpty.
Lemma t_malloc_ok : table_ok Plain.M.loaded_segments t_malloc.
Proof.
  assert (E : t_malloc = build_table Plain.M.loaded_segments 0x1b7ad0%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___libc_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7ad4%Z 115%nat TEmpty.
Lemma t___libc_free_ok : table_ok Plain.M.loaded_segments t___libc_free.
Proof.
  assert (E : t___libc_free = build_table Plain.M.loaded_segments 0x1b7ad4%Z 115%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
