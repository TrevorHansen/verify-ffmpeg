(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 20 functions, 2072 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_hexfloat: hexfloat, 454 instructions at 0x1c4500, no line table
    t_scanexp__c67600: scanexp, 156 instructions at 0x1c4c18, no line table
    t___extendsftf2: __extendsftf2, 87 instructions at 0x1c4e88, no line table
    t_copysignl: copysignl, 10 instructions at 0x1c4fe4, no line table
    t_fmodl: fmodl, 183 instructions at 0x1c500c, no line table
    t_fabsl: fabsl, 3 instructions at 0x1c52e8, no line table
    t_scalbnl: scalbnl, 84 instructions at 0x1c52f4, no line table
    t___trunctfsf2: __trunctfsf2, 131 instructions at 0x1c5444, no line table
    t___intscan: __intscan, 374 instructions at 0x1c5650, no line table
    t_mbsinit: mbsinit, 6 instructions at 0x1c5c28, no line table
    t_bsearch: bsearch, 42 instructions at 0x1c5cd8, no line table
    t_strtod: strtod, 41 instructions at 0x1c5d80, no line table
    t_strtoull: strtoull (also __strtoull_internal), 44 instructions at 0x1c5e24, no line table
    t_strtoll: strtoll (also __strtoll_internal), 46 instructions at 0x1c5ed4, no line table
    t_strtoul: strtoul (also __strtoul_internal), 44 instructions at 0x1c5f8c, no line table
    t_strtol: strtol (also __strtol_internal), 46 instructions at 0x1c603c, no line table
    t_bcmp: bcmp, 1 instructions at 0x1c60f4, no line table
    t_memchr: memchr, 51 instructions at 0x1c60f8, no line table
    t_memcmp: memcmp, 12 instructions at 0x1c61c4, no line table
    t_memcpy: memcpy, 257 instructions at 0x1c61f4, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_hexfloat : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c4500%Z 454%nat TEmpty.
Lemma t_hexfloat_ok : table_ok Plain.M.loaded_segments t_hexfloat.
Proof.
  assert (E : t_hexfloat = build_table Plain.M.loaded_segments 0x1c4500%Z 454%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_scanexp__c67600 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c4c18%Z 156%nat TEmpty.
Lemma t_scanexp__c67600_ok : table_ok Plain.M.loaded_segments t_scanexp__c67600.
Proof.
  assert (E : t_scanexp__c67600 = build_table Plain.M.loaded_segments 0x1c4c18%Z 156%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___extendsftf2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c4e88%Z 87%nat TEmpty.
Lemma t___extendsftf2_ok : table_ok Plain.M.loaded_segments t___extendsftf2.
Proof.
  assert (E : t___extendsftf2 = build_table Plain.M.loaded_segments 0x1c4e88%Z 87%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_copysignl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c4fe4%Z 10%nat TEmpty.
Lemma t_copysignl_ok : table_ok Plain.M.loaded_segments t_copysignl.
Proof.
  assert (E : t_copysignl = build_table Plain.M.loaded_segments 0x1c4fe4%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fmodl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c500c%Z 183%nat TEmpty.
Lemma t_fmodl_ok : table_ok Plain.M.loaded_segments t_fmodl.
Proof.
  assert (E : t_fmodl = build_table Plain.M.loaded_segments 0x1c500c%Z 183%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fabsl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c52e8%Z 3%nat TEmpty.
Lemma t_fabsl_ok : table_ok Plain.M.loaded_segments t_fabsl.
Proof.
  assert (E : t_fabsl = build_table Plain.M.loaded_segments 0x1c52e8%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_scalbnl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c52f4%Z 84%nat TEmpty.
Lemma t_scalbnl_ok : table_ok Plain.M.loaded_segments t_scalbnl.
Proof.
  assert (E : t_scalbnl = build_table Plain.M.loaded_segments 0x1c52f4%Z 84%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___trunctfsf2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5444%Z 131%nat TEmpty.
Lemma t___trunctfsf2_ok : table_ok Plain.M.loaded_segments t___trunctfsf2.
Proof.
  assert (E : t___trunctfsf2 = build_table Plain.M.loaded_segments 0x1c5444%Z 131%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___intscan : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5650%Z 374%nat TEmpty.
Lemma t___intscan_ok : table_ok Plain.M.loaded_segments t___intscan.
Proof.
  assert (E : t___intscan = build_table Plain.M.loaded_segments 0x1c5650%Z 374%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_mbsinit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5c28%Z 6%nat TEmpty.
Lemma t_mbsinit_ok : table_ok Plain.M.loaded_segments t_mbsinit.
Proof.
  assert (E : t_mbsinit = build_table Plain.M.loaded_segments 0x1c5c28%Z 6%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bsearch : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5cd8%Z 42%nat TEmpty.
Lemma t_bsearch_ok : table_ok Plain.M.loaded_segments t_bsearch.
Proof.
  assert (E : t_bsearch = build_table Plain.M.loaded_segments 0x1c5cd8%Z 42%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strtod : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5d80%Z 41%nat TEmpty.
Lemma t_strtod_ok : table_ok Plain.M.loaded_segments t_strtod.
Proof.
  assert (E : t_strtod = build_table Plain.M.loaded_segments 0x1c5d80%Z 41%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strtoull : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5e24%Z 44%nat TEmpty.
Lemma t_strtoull_ok : table_ok Plain.M.loaded_segments t_strtoull.
Proof.
  assert (E : t_strtoull = build_table Plain.M.loaded_segments 0x1c5e24%Z 44%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strtoll : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5ed4%Z 46%nat TEmpty.
Lemma t_strtoll_ok : table_ok Plain.M.loaded_segments t_strtoll.
Proof.
  assert (E : t_strtoll = build_table Plain.M.loaded_segments 0x1c5ed4%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strtoul : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c5f8c%Z 44%nat TEmpty.
Lemma t_strtoul_ok : table_ok Plain.M.loaded_segments t_strtoul.
Proof.
  assert (E : t_strtoul = build_table Plain.M.loaded_segments 0x1c5f8c%Z 44%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strtol : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c603c%Z 46%nat TEmpty.
Lemma t_strtol_ok : table_ok Plain.M.loaded_segments t_strtol.
Proof.
  assert (E : t_strtol = build_table Plain.M.loaded_segments 0x1c603c%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_bcmp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c60f4%Z 1%nat TEmpty.
Lemma t_bcmp_ok : table_ok Plain.M.loaded_segments t_bcmp.
Proof.
  assert (E : t_bcmp = build_table Plain.M.loaded_segments 0x1c60f4%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_memchr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c60f8%Z 51%nat TEmpty.
Lemma t_memchr_ok : table_ok Plain.M.loaded_segments t_memchr.
Proof.
  assert (E : t_memchr = build_table Plain.M.loaded_segments 0x1c60f8%Z 51%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_memcmp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c61c4%Z 12%nat TEmpty.
Lemma t_memcmp_ok : table_ok Plain.M.loaded_segments t_memcmp.
Proof.
  assert (E : t_memcmp = build_table Plain.M.loaded_segments 0x1c61c4%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_memcpy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c61f4%Z 257%nat TEmpty.
Lemma t_memcpy_ok : table_ok Plain.M.loaded_segments t_memcpy.
Proof.
  assert (E : t_memcpy = build_table Plain.M.loaded_segments 0x1c61f4%Z 257%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
