(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 10 functions, 897 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t___strftime_fmt_1: __strftime_fmt_1, 393 instructions at 0x1cc60c, no line table
    t_week_num: week_num, 154 instructions at 0x1ccc30, no line table
    t_strftime_l: strftime_l (also __strftime_l), 214 instructions at 0x1cce98, no line table
    t_strftime: strftime, 3 instructions at 0x1cd1f0, no line table
    t_nl_langinfo_l: nl_langinfo_l (also __nl_langinfo_l), 71 instructions at 0x1cd1fc, no line table
    t__exit: _exit, 3 instructions at 0x1cd318, no line table
    t_close: close, 21 instructions at 0x1cd324, no line table
    t_isatty: isatty, 22 instructions at 0x1cd378, no line table
    t_lseek: lseek (also __lseek), 3 instructions at 0x1cd3d0, no line table
    t_read: read, 13 instructions at 0x1cd3dc, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t___strftime_fmt_1 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc60c%Z 393%nat TEmpty.
Lemma t___strftime_fmt_1_ok : table_ok Plain.M.loaded_segments t___strftime_fmt_1.
Proof.
  assert (E : t___strftime_fmt_1 = build_table Plain.M.loaded_segments 0x1cc60c%Z 393%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_week_num : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ccc30%Z 154%nat TEmpty.
Lemma t_week_num_ok : table_ok Plain.M.loaded_segments t_week_num.
Proof.
  assert (E : t_week_num = build_table Plain.M.loaded_segments 0x1ccc30%Z 154%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strftime_l : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cce98%Z 214%nat TEmpty.
Lemma t_strftime_l_ok : table_ok Plain.M.loaded_segments t_strftime_l.
Proof.
  assert (E : t_strftime_l = build_table Plain.M.loaded_segments 0x1cce98%Z 214%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strftime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd1f0%Z 3%nat TEmpty.
Lemma t_strftime_ok : table_ok Plain.M.loaded_segments t_strftime.
Proof.
  assert (E : t_strftime = build_table Plain.M.loaded_segments 0x1cd1f0%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_nl_langinfo_l : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd1fc%Z 71%nat TEmpty.
Lemma t_nl_langinfo_l_ok : table_ok Plain.M.loaded_segments t_nl_langinfo_l.
Proof.
  assert (E : t_nl_langinfo_l = build_table Plain.M.loaded_segments 0x1cd1fc%Z 71%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t__exit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd318%Z 3%nat TEmpty.
Lemma t__exit_ok : table_ok Plain.M.loaded_segments t__exit.
Proof.
  assert (E : t__exit = build_table Plain.M.loaded_segments 0x1cd318%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_close : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd324%Z 21%nat TEmpty.
Lemma t_close_ok : table_ok Plain.M.loaded_segments t_close.
Proof.
  assert (E : t_close = build_table Plain.M.loaded_segments 0x1cd324%Z 21%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_isatty : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd378%Z 22%nat TEmpty.
Lemma t_isatty_ok : table_ok Plain.M.loaded_segments t_isatty.
Proof.
  assert (E : t_isatty = build_table Plain.M.loaded_segments 0x1cd378%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_lseek : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd3d0%Z 3%nat TEmpty.
Lemma t_lseek_ok : table_ok Plain.M.loaded_segments t_lseek.
Proof.
  assert (E : t_lseek = build_table Plain.M.loaded_segments 0x1cd3d0%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_read : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cd3dc%Z 13%nat TEmpty.
Lemma t_read_ok : table_ok Plain.M.loaded_segments t_read.
Proof.
  assert (E : t_read = build_table Plain.M.loaded_segments 0x1cd3dc%Z 13%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
