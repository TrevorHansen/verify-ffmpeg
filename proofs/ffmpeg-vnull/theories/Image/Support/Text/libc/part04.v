(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 20 functions, 2026 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_asin: asin, 157 instructions at 0x1b9e08, no line table
    t_atan: atan, 136 instructions at 0x1ba07c, no line table
    t_atan2: atan2, 142 instructions at 0x1ba29c, no line table
    t_cos: cos, 71 instructions at 0x1ba4d4, no line table
    t___cos: __cos, 34 instructions at 0x1ba5f0, no line table
    t___rem_pio2: __rem_pio2, 271 instructions at 0x1ba678, no line table
    t___rem_pio2_large: __rem_pio2_large, 556 instructions at 0x1baab4, no line table
    t___sin: __sin, 34 instructions at 0x1bb364, no line table
    t_cosh: cosh, 52 instructions at 0x1bb3ec, no line table
    t___expo2: __expo2, 17 instructions at 0x1bb4bc, no line table
    t_exp: exp, 73 instructions at 0x1bb500, no line table
    t_specialcase__ecbb21: specialcase, 45 instructions at 0x1bb624, no line table
    t___math_oflow: __math_oflow, 3 instructions at 0x1bb6d8, no line table
    t___math_xflow: __math_xflow, 9 instructions at 0x1bb6e4, no line table
    t___math_uflow: __math_uflow, 3 instructions at 0x1bb708, no line table
    t_exp2: exp2, 77 instructions at 0x1bb714, no line table
    t_specialcase__fa0967: specialcase, 45 instructions at 0x1bb848, no line table
    t_expm1: expm1, 171 instructions at 0x1bb8fc, no line table
    t_floor: floor, 36 instructions at 0x1bbba8, no line table
    t_fmod: fmod, 94 instructions at 0x1bbc38, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_asin : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b9e08%Z 157%nat TEmpty.
Lemma t_asin_ok : table_ok Plain.M.loaded_segments t_asin.
Proof.
  assert (E : t_asin = build_table Plain.M.loaded_segments 0x1b9e08%Z 157%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_atan : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ba07c%Z 136%nat TEmpty.
Lemma t_atan_ok : table_ok Plain.M.loaded_segments t_atan.
Proof.
  assert (E : t_atan = build_table Plain.M.loaded_segments 0x1ba07c%Z 136%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_atan2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ba29c%Z 142%nat TEmpty.
Lemma t_atan2_ok : table_ok Plain.M.loaded_segments t_atan2.
Proof.
  assert (E : t_atan2 = build_table Plain.M.loaded_segments 0x1ba29c%Z 142%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_cos : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ba4d4%Z 71%nat TEmpty.
Lemma t_cos_ok : table_ok Plain.M.loaded_segments t_cos.
Proof.
  assert (E : t_cos = build_table Plain.M.loaded_segments 0x1ba4d4%Z 71%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___cos : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ba5f0%Z 34%nat TEmpty.
Lemma t___cos_ok : table_ok Plain.M.loaded_segments t___cos.
Proof.
  assert (E : t___cos = build_table Plain.M.loaded_segments 0x1ba5f0%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___rem_pio2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ba678%Z 271%nat TEmpty.
Lemma t___rem_pio2_ok : table_ok Plain.M.loaded_segments t___rem_pio2.
Proof.
  assert (E : t___rem_pio2 = build_table Plain.M.loaded_segments 0x1ba678%Z 271%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___rem_pio2_large : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1baab4%Z 556%nat TEmpty.
Lemma t___rem_pio2_large_ok : table_ok Plain.M.loaded_segments t___rem_pio2_large.
Proof.
  assert (E : t___rem_pio2_large = build_table Plain.M.loaded_segments 0x1baab4%Z 556%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___sin : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb364%Z 34%nat TEmpty.
Lemma t___sin_ok : table_ok Plain.M.loaded_segments t___sin.
Proof.
  assert (E : t___sin = build_table Plain.M.loaded_segments 0x1bb364%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_cosh : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb3ec%Z 52%nat TEmpty.
Lemma t_cosh_ok : table_ok Plain.M.loaded_segments t_cosh.
Proof.
  assert (E : t_cosh = build_table Plain.M.loaded_segments 0x1bb3ec%Z 52%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___expo2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb4bc%Z 17%nat TEmpty.
Lemma t___expo2_ok : table_ok Plain.M.loaded_segments t___expo2.
Proof.
  assert (E : t___expo2 = build_table Plain.M.loaded_segments 0x1bb4bc%Z 17%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_exp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb500%Z 73%nat TEmpty.
Lemma t_exp_ok : table_ok Plain.M.loaded_segments t_exp.
Proof.
  assert (E : t_exp = build_table Plain.M.loaded_segments 0x1bb500%Z 73%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_specialcase__ecbb21 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb624%Z 45%nat TEmpty.
Lemma t_specialcase__ecbb21_ok : table_ok Plain.M.loaded_segments t_specialcase__ecbb21.
Proof.
  assert (E : t_specialcase__ecbb21 = build_table Plain.M.loaded_segments 0x1bb624%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___math_oflow : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb6d8%Z 3%nat TEmpty.
Lemma t___math_oflow_ok : table_ok Plain.M.loaded_segments t___math_oflow.
Proof.
  assert (E : t___math_oflow = build_table Plain.M.loaded_segments 0x1bb6d8%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___math_xflow : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb6e4%Z 9%nat TEmpty.
Lemma t___math_xflow_ok : table_ok Plain.M.loaded_segments t___math_xflow.
Proof.
  assert (E : t___math_xflow = build_table Plain.M.loaded_segments 0x1bb6e4%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___math_uflow : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb708%Z 3%nat TEmpty.
Lemma t___math_uflow_ok : table_ok Plain.M.loaded_segments t___math_uflow.
Proof.
  assert (E : t___math_uflow = build_table Plain.M.loaded_segments 0x1bb708%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_exp2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb714%Z 77%nat TEmpty.
Lemma t_exp2_ok : table_ok Plain.M.loaded_segments t_exp2.
Proof.
  assert (E : t_exp2 = build_table Plain.M.loaded_segments 0x1bb714%Z 77%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_specialcase__fa0967 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb848%Z 45%nat TEmpty.
Lemma t_specialcase__fa0967_ok : table_ok Plain.M.loaded_segments t_specialcase__fa0967.
Proof.
  assert (E : t_specialcase__fa0967 = build_table Plain.M.loaded_segments 0x1bb848%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_expm1 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bb8fc%Z 171%nat TEmpty.
Lemma t_expm1_ok : table_ok Plain.M.loaded_segments t_expm1.
Proof.
  assert (E : t_expm1 = build_table Plain.M.loaded_segments 0x1bb8fc%Z 171%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_floor : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bbba8%Z 36%nat TEmpty.
Lemma t_floor_ok : table_ok Plain.M.loaded_segments t_floor.
Proof.
  assert (E : t_floor = build_table Plain.M.loaded_segments 0x1bbba8%Z 36%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fmod : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bbc38%Z 94%nat TEmpty.
Lemma t_fmod_ok : table_ok Plain.M.loaded_segments t_fmod.
Proof.
  assert (E : t_fmod = build_table Plain.M.loaded_segments 0x1bbc38%Z 94%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
