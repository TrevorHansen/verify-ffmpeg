(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 23 functions, 3367 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_strerror: strerror, 15 instructions at 0x1c1064, no line table
    t_dummy__4e8fbb_3: dummy (also __lctrans_impl), 1 instructions at 0x1c10a0, no line table
    t___lctrans: __lctrans, 1 instructions at 0x1c10a4, no line table
    t___signbitl: __signbitl, 2 instructions at 0x1c10a8, no line table
    t___fpclassifyl: __fpclassifyl, 17 instructions at 0x1c10b0, no line table
    t_frexpl: frexpl, 54 instructions at 0x1c10f4, no line table
    t___eqtf2: __eqtf2 (also __letf2, __lttf2, __netf2, __cmptf2), 50 instructions at 0x1c11cc, no line table
    t___getf2: __getf2 (also __gttf2), 47 instructions at 0x1c1294, no line table
    t___floatsitf: __floatsitf, 66 instructions at 0x1c1350, no line table
    t___subtf3: __subtf3, 4 instructions at 0x1c1458, no line table
    t___fixunstfsi: __fixunstfsi, 37 instructions at 0x1c1468, no line table
    t___fixtfsi: __fixtfsi, 42 instructions at 0x1c14fc, no line table
    t___divtf3: __divtf3, 577 instructions at 0x1c15a4, no line table
    t_vprintf: vprintf, 7 instructions at 0x1c1ea8, no line table
    t_vsnprintf: vsnprintf, 51 instructions at 0x1c1ec4, no line table
    t_sn_write: sn_write, 55 instructions at 0x1c1f90, no line table
    t_vsscanf: vsscanf (also __isoc99_vsscanf), 39 instructions at 0x1c206c, no line table
    t_string_read: string_read, 41 instructions at 0x1c2108, no line table
    t_vfscanf: vfscanf (also __isoc99_vfscanf), 720 instructions at 0x1c21ac, no line table
    t___shlim: __shlim, 14 instructions at 0x1c2cec, no line table
    t___shgetc: __shgetc, 50 instructions at 0x1c2d24, no line table
    t___uflow: __uflow, 35 instructions at 0x1c2dec, no line table
    t___floatscan: __floatscan, 1442 instructions at 0x1c2e78, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_strerror : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1064%Z 15%nat TEmpty.
Lemma t_strerror_ok : table_ok Plain.M.loaded_segments t_strerror.
Proof.
  assert (E : t_strerror = build_table Plain.M.loaded_segments 0x1c1064%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_dummy__4e8fbb_3 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c10a0%Z 1%nat TEmpty.
Lemma t_dummy__4e8fbb_3_ok : table_ok Plain.M.loaded_segments t_dummy__4e8fbb_3.
Proof.
  assert (E : t_dummy__4e8fbb_3 = build_table Plain.M.loaded_segments 0x1c10a0%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___lctrans : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c10a4%Z 1%nat TEmpty.
Lemma t___lctrans_ok : table_ok Plain.M.loaded_segments t___lctrans.
Proof.
  assert (E : t___lctrans = build_table Plain.M.loaded_segments 0x1c10a4%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___signbitl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c10a8%Z 2%nat TEmpty.
Lemma t___signbitl_ok : table_ok Plain.M.loaded_segments t___signbitl.
Proof.
  assert (E : t___signbitl = build_table Plain.M.loaded_segments 0x1c10a8%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___fpclassifyl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c10b0%Z 17%nat TEmpty.
Lemma t___fpclassifyl_ok : table_ok Plain.M.loaded_segments t___fpclassifyl.
Proof.
  assert (E : t___fpclassifyl = build_table Plain.M.loaded_segments 0x1c10b0%Z 17%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_frexpl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c10f4%Z 54%nat TEmpty.
Lemma t_frexpl_ok : table_ok Plain.M.loaded_segments t_frexpl.
Proof.
  assert (E : t_frexpl = build_table Plain.M.loaded_segments 0x1c10f4%Z 54%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___eqtf2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c11cc%Z 50%nat TEmpty.
Lemma t___eqtf2_ok : table_ok Plain.M.loaded_segments t___eqtf2.
Proof.
  assert (E : t___eqtf2 = build_table Plain.M.loaded_segments 0x1c11cc%Z 50%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___getf2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1294%Z 47%nat TEmpty.
Lemma t___getf2_ok : table_ok Plain.M.loaded_segments t___getf2.
Proof.
  assert (E : t___getf2 = build_table Plain.M.loaded_segments 0x1c1294%Z 47%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___floatsitf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1350%Z 66%nat TEmpty.
Lemma t___floatsitf_ok : table_ok Plain.M.loaded_segments t___floatsitf.
Proof.
  assert (E : t___floatsitf = build_table Plain.M.loaded_segments 0x1c1350%Z 66%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___subtf3 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1458%Z 4%nat TEmpty.
Lemma t___subtf3_ok : table_ok Plain.M.loaded_segments t___subtf3.
Proof.
  assert (E : t___subtf3 = build_table Plain.M.loaded_segments 0x1c1458%Z 4%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___fixunstfsi : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1468%Z 37%nat TEmpty.
Lemma t___fixunstfsi_ok : table_ok Plain.M.loaded_segments t___fixunstfsi.
Proof.
  assert (E : t___fixunstfsi = build_table Plain.M.loaded_segments 0x1c1468%Z 37%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___fixtfsi : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c14fc%Z 42%nat TEmpty.
Lemma t___fixtfsi_ok : table_ok Plain.M.loaded_segments t___fixtfsi.
Proof.
  assert (E : t___fixtfsi = build_table Plain.M.loaded_segments 0x1c14fc%Z 42%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___divtf3 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c15a4%Z 577%nat TEmpty.
Lemma t___divtf3_ok : table_ok Plain.M.loaded_segments t___divtf3.
Proof.
  assert (E : t___divtf3 = build_table Plain.M.loaded_segments 0x1c15a4%Z 577%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_vprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1ea8%Z 7%nat TEmpty.
Lemma t_vprintf_ok : table_ok Plain.M.loaded_segments t_vprintf.
Proof.
  assert (E : t_vprintf = build_table Plain.M.loaded_segments 0x1c1ea8%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_vsnprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1ec4%Z 51%nat TEmpty.
Lemma t_vsnprintf_ok : table_ok Plain.M.loaded_segments t_vsnprintf.
Proof.
  assert (E : t_vsnprintf = build_table Plain.M.loaded_segments 0x1c1ec4%Z 51%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sn_write : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c1f90%Z 55%nat TEmpty.
Lemma t_sn_write_ok : table_ok Plain.M.loaded_segments t_sn_write.
Proof.
  assert (E : t_sn_write = build_table Plain.M.loaded_segments 0x1c1f90%Z 55%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_vsscanf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c206c%Z 39%nat TEmpty.
Lemma t_vsscanf_ok : table_ok Plain.M.loaded_segments t_vsscanf.
Proof.
  assert (E : t_vsscanf = build_table Plain.M.loaded_segments 0x1c206c%Z 39%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_string_read : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c2108%Z 41%nat TEmpty.
Lemma t_string_read_ok : table_ok Plain.M.loaded_segments t_string_read.
Proof.
  assert (E : t_string_read = build_table Plain.M.loaded_segments 0x1c2108%Z 41%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_vfscanf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c21ac%Z 720%nat TEmpty.
Lemma t_vfscanf_ok : table_ok Plain.M.loaded_segments t_vfscanf.
Proof.
  assert (E : t_vfscanf = build_table Plain.M.loaded_segments 0x1c21ac%Z 720%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___shlim : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c2cec%Z 14%nat TEmpty.
Lemma t___shlim_ok : table_ok Plain.M.loaded_segments t___shlim.
Proof.
  assert (E : t___shlim = build_table Plain.M.loaded_segments 0x1c2cec%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___shgetc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c2d24%Z 50%nat TEmpty.
Lemma t___shgetc_ok : table_ok Plain.M.loaded_segments t___shgetc.
Proof.
  assert (E : t___shgetc = build_table Plain.M.loaded_segments 0x1c2d24%Z 50%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___uflow : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c2dec%Z 35%nat TEmpty.
Lemma t___uflow_ok : table_ok Plain.M.loaded_segments t___uflow.
Proof.
  assert (E : t___uflow = build_table Plain.M.loaded_segments 0x1c2dec%Z 35%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___floatscan : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c2e78%Z 1442%nat TEmpty.
Lemma t___floatscan_ok : table_ok Plain.M.loaded_segments t___floatscan.
Proof.
  assert (E : t___floatscan = build_table Plain.M.loaded_segments 0x1c2e78%Z 1442%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
