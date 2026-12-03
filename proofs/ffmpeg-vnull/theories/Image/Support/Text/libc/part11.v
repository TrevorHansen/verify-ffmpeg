(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 16 functions, 1976 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_localtime_r: localtime_r (also __localtime_r), 39 instructions at 0x1ca72c, no line table
    t___secs_to_zone: __secs_to_zone, 329 instructions at 0x1ca7c8, no line table
    t_rule_to_secs: rule_to_secs, 102 instructions at 0x1cacec, no line table
    t___tm_to_tzname: __tm_to_tzname, 42 instructions at 0x1cae84, no line table
    t_do_tzset: do_tzset, 653 instructions at 0x1caf2c, no line table
    t_getname: getname, 135 instructions at 0x1cb960, no line table
    t_getoff: getoff, 81 instructions at 0x1cbb7c, no line table
    t_getrule: getrule, 107 instructions at 0x1cbcc0, no line table
    t___year_to_secs: __year_to_secs, 90 instructions at 0x1cbe6c, no line table
    t___month_to_secs: __month_to_secs, 15 instructions at 0x1cbfd4, no line table
    t___map_file: __map_file, 57 instructions at 0x1cc010, no line table
    t_fstat: fstat (also __fstat), 14 instructions at 0x1cc0f4, no line table
    t_fstatat: fstatat (also __fstatat), 97 instructions at 0x1cc12c, no line table
    t___procfdname: __procfdname, 66 instructions at 0x1cc2b0, no line table
    t_mktime: mktime, 83 instructions at 0x1cc3b8, no line table
    t___tm_to_secs: __tm_to_secs, 66 instructions at 0x1cc504, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_localtime_r : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ca72c%Z 39%nat TEmpty.
Lemma t_localtime_r_ok : table_ok Plain.M.loaded_segments t_localtime_r.
Proof.
  assert (E : t_localtime_r = build_table Plain.M.loaded_segments 0x1ca72c%Z 39%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___secs_to_zone : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ca7c8%Z 329%nat TEmpty.
Lemma t___secs_to_zone_ok : table_ok Plain.M.loaded_segments t___secs_to_zone.
Proof.
  assert (E : t___secs_to_zone = build_table Plain.M.loaded_segments 0x1ca7c8%Z 329%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_rule_to_secs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cacec%Z 102%nat TEmpty.
Lemma t_rule_to_secs_ok : table_ok Plain.M.loaded_segments t_rule_to_secs.
Proof.
  assert (E : t_rule_to_secs = build_table Plain.M.loaded_segments 0x1cacec%Z 102%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___tm_to_tzname : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cae84%Z 42%nat TEmpty.
Lemma t___tm_to_tzname_ok : table_ok Plain.M.loaded_segments t___tm_to_tzname.
Proof.
  assert (E : t___tm_to_tzname = build_table Plain.M.loaded_segments 0x1cae84%Z 42%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_do_tzset : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1caf2c%Z 653%nat TEmpty.
Lemma t_do_tzset_ok : table_ok Plain.M.loaded_segments t_do_tzset.
Proof.
  assert (E : t_do_tzset = build_table Plain.M.loaded_segments 0x1caf2c%Z 653%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_getname : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cb960%Z 135%nat TEmpty.
Lemma t_getname_ok : table_ok Plain.M.loaded_segments t_getname.
Proof.
  assert (E : t_getname = build_table Plain.M.loaded_segments 0x1cb960%Z 135%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_getoff : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cbb7c%Z 81%nat TEmpty.
Lemma t_getoff_ok : table_ok Plain.M.loaded_segments t_getoff.
Proof.
  assert (E : t_getoff = build_table Plain.M.loaded_segments 0x1cbb7c%Z 81%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_getrule : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cbcc0%Z 107%nat TEmpty.
Lemma t_getrule_ok : table_ok Plain.M.loaded_segments t_getrule.
Proof.
  assert (E : t_getrule = build_table Plain.M.loaded_segments 0x1cbcc0%Z 107%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___year_to_secs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cbe6c%Z 90%nat TEmpty.
Lemma t___year_to_secs_ok : table_ok Plain.M.loaded_segments t___year_to_secs.
Proof.
  assert (E : t___year_to_secs = build_table Plain.M.loaded_segments 0x1cbe6c%Z 90%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___month_to_secs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cbfd4%Z 15%nat TEmpty.
Lemma t___month_to_secs_ok : table_ok Plain.M.loaded_segments t___month_to_secs.
Proof.
  assert (E : t___month_to_secs = build_table Plain.M.loaded_segments 0x1cbfd4%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___map_file : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc010%Z 57%nat TEmpty.
Lemma t___map_file_ok : table_ok Plain.M.loaded_segments t___map_file.
Proof.
  assert (E : t___map_file = build_table Plain.M.loaded_segments 0x1cc010%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fstat : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc0f4%Z 14%nat TEmpty.
Lemma t_fstat_ok : table_ok Plain.M.loaded_segments t_fstat.
Proof.
  assert (E : t_fstat = build_table Plain.M.loaded_segments 0x1cc0f4%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fstatat : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc12c%Z 97%nat TEmpty.
Lemma t_fstatat_ok : table_ok Plain.M.loaded_segments t_fstatat.
Proof.
  assert (E : t_fstatat = build_table Plain.M.loaded_segments 0x1cc12c%Z 97%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___procfdname : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc2b0%Z 66%nat TEmpty.
Lemma t___procfdname_ok : table_ok Plain.M.loaded_segments t___procfdname.
Proof.
  assert (E : t___procfdname = build_table Plain.M.loaded_segments 0x1cc2b0%Z 66%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_mktime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc3b8%Z 83%nat TEmpty.
Lemma t_mktime_ok : table_ok Plain.M.loaded_segments t_mktime.
Proof.
  assert (E : t_mktime = build_table Plain.M.loaded_segments 0x1cc3b8%Z 83%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___tm_to_secs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1cc504%Z 66%nat TEmpty.
Lemma t___tm_to_secs_ok : table_ok Plain.M.loaded_segments t___tm_to_secs.
Proof.
  assert (E : t___tm_to_secs = build_table Plain.M.loaded_segments 0x1cc504%Z 66%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
