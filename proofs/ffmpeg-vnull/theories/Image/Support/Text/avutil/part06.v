(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 15 functions, 2017 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_reduce: av_reduce, 108 instructions at 0x88ec4, libavutil/rational.c:37-77
    t_av_d2q: av_d2q, 58 instructions at 0x8910c, libavutil/rational.c:111-127
    t_av_gcd: av_gcd, 53 instructions at 0x89288, libavutil/mathematics.c:40-56,libavutil/intmath.h:136-136
    t_av_rescale_rnd: av_rescale_rnd, 119 instructions at 0x8935c, libavutil/mathematics.c:59-127
    t_av_rescale_q: av_rescale_q, 8 instructions at 0x8955c, libavutil/mathematics.c:137-139
    t_av_strtod: av_strtod, 91 instructions at 0x8957c, libavutil/eval.c:111-146,libavutil/ffmath.h:46-46
    t_av_expr_free: av_expr_free, 26 instructions at 0x896e8, libavutil/eval.c:369-380
    t_av_expr_parse: av_expr_parse, 135 instructions at 0x89750, libavutil/eval.c:740-796,libavutil/avstring.h:220-220
    t_parse_expr: parse_expr, 89 instructions at 0x8996c, libavutil/eval.c:553-692
    t_verify_expr: verify_expr, 65 instructions at 0x89ad0, libavutil/eval.c:695-733
    t_eval_expr: eval_expr, 835 instructions at 0x89c40, libavutil/eval.c:197-364,libavutil/common.h:183-418,libavutil/sfc64.h:42-45
    t_av_expr_parse_and_eval: av_expr_parse_and_eval, 63 instructions at 0x8a94c, libavutil/eval.c:828-855
    t_parse_subexpr: parse_subexpr, 81 instructions at 0x8aa48, libavutil/eval.c:553-662
    t_parse_term: parse_term, 96 instructions at 0x8ab8c, libavutil/eval.c:553-638
    t_parse_factor: parse_factor, 190 instructions at 0x8ad0c, libavutil/eval.c:553-614
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_reduce : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x88ec4%Z 108%nat TEmpty.
Lemma t_av_reduce_ok : table_ok Plain.M.loaded_segments t_av_reduce.
Proof.
  assert (E : t_av_reduce = build_table Plain.M.loaded_segments 0x88ec4%Z 108%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_d2q : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8910c%Z 58%nat TEmpty.
Lemma t_av_d2q_ok : table_ok Plain.M.loaded_segments t_av_d2q.
Proof.
  assert (E : t_av_d2q = build_table Plain.M.loaded_segments 0x8910c%Z 58%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_gcd : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x89288%Z 53%nat TEmpty.
Lemma t_av_gcd_ok : table_ok Plain.M.loaded_segments t_av_gcd.
Proof.
  assert (E : t_av_gcd = build_table Plain.M.loaded_segments 0x89288%Z 53%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_rescale_rnd : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8935c%Z 119%nat TEmpty.
Lemma t_av_rescale_rnd_ok : table_ok Plain.M.loaded_segments t_av_rescale_rnd.
Proof.
  assert (E : t_av_rescale_rnd = build_table Plain.M.loaded_segments 0x8935c%Z 119%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_rescale_q : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8955c%Z 8%nat TEmpty.
Lemma t_av_rescale_q_ok : table_ok Plain.M.loaded_segments t_av_rescale_q.
Proof.
  assert (E : t_av_rescale_q = build_table Plain.M.loaded_segments 0x8955c%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strtod : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8957c%Z 91%nat TEmpty.
Lemma t_av_strtod_ok : table_ok Plain.M.loaded_segments t_av_strtod.
Proof.
  assert (E : t_av_strtod = build_table Plain.M.loaded_segments 0x8957c%Z 91%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_expr_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x896e8%Z 26%nat TEmpty.
Lemma t_av_expr_free_ok : table_ok Plain.M.loaded_segments t_av_expr_free.
Proof.
  assert (E : t_av_expr_free = build_table Plain.M.loaded_segments 0x896e8%Z 26%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_expr_parse : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x89750%Z 135%nat TEmpty.
Lemma t_av_expr_parse_ok : table_ok Plain.M.loaded_segments t_av_expr_parse.
Proof.
  assert (E : t_av_expr_parse = build_table Plain.M.loaded_segments 0x89750%Z 135%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_parse_expr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8996c%Z 89%nat TEmpty.
Lemma t_parse_expr_ok : table_ok Plain.M.loaded_segments t_parse_expr.
Proof.
  assert (E : t_parse_expr = build_table Plain.M.loaded_segments 0x8996c%Z 89%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_verify_expr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x89ad0%Z 65%nat TEmpty.
Lemma t_verify_expr_ok : table_ok Plain.M.loaded_segments t_verify_expr.
Proof.
  assert (E : t_verify_expr = build_table Plain.M.loaded_segments 0x89ad0%Z 65%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_eval_expr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x89c40%Z 835%nat TEmpty.
Lemma t_eval_expr_ok : table_ok Plain.M.loaded_segments t_eval_expr.
Proof.
  assert (E : t_eval_expr = build_table Plain.M.loaded_segments 0x89c40%Z 835%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_expr_parse_and_eval : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8a94c%Z 63%nat TEmpty.
Lemma t_av_expr_parse_and_eval_ok : table_ok Plain.M.loaded_segments t_av_expr_parse_and_eval.
Proof.
  assert (E : t_av_expr_parse_and_eval = build_table Plain.M.loaded_segments 0x8a94c%Z 63%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_parse_subexpr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8aa48%Z 81%nat TEmpty.
Lemma t_parse_subexpr_ok : table_ok Plain.M.loaded_segments t_parse_subexpr.
Proof.
  assert (E : t_parse_subexpr = build_table Plain.M.loaded_segments 0x8aa48%Z 81%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_parse_term : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8ab8c%Z 96%nat TEmpty.
Lemma t_parse_term_ok : table_ok Plain.M.loaded_segments t_parse_term.
Proof.
  assert (E : t_parse_term = build_table Plain.M.loaded_segments 0x8ab8c%Z 96%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_parse_factor : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8ad0c%Z 190%nat TEmpty.
Lemma t_parse_factor_ok : table_ok Plain.M.loaded_segments t_parse_factor.
Proof.
  assert (E : t_parse_factor = build_table Plain.M.loaded_segments 0x8ad0c%Z 190%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
