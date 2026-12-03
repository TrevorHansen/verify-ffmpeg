(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 25 functions, 2313 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_ffstring_read: ffstring_read, 43 instructions at 0x869a4, libavutil/avsscanf.c:62-74
    t_ffshgetc: ffshgetc, 64 instructions at 0x86a50, libavutil/avsscanf.c:57-112
    t_scanexp__avsscanf: scanexp, 125 instructions at 0x86b50, libavutil/avsscanf.c:214-237
    t_av_strlcpy: av_strlcpy, 41 instructions at 0x86d44, libavutil/avstring.c:86-92
    t_av_strlcatf: av_strlcatf, 36 instructions at 0x86ee4, libavutil/avstring.c:104-112
    t_av_get_token: av_get_token, 114 instructions at 0x86f74, libavutil/avstring.c:144-177
    t_av_strtok: av_strtok, 42 instructions at 0x8713c, libavutil/avstring.c:180-206
    t_av_strcasecmp: av_strcasecmp, 16 instructions at 0x871e4, libavutil/avstring.c:212-215,libavutil/avstring.h:239-239
    t_av_strncasecmp: av_strncasecmp, 22 instructions at 0x87224, libavutil/avstring.c:221-228,libavutil/avstring.h:239-239
    t_av_match_name: av_match_name, 93 instructions at 0x8727c, libavutil/avstring.c:221-365,libavutil/avstring.h:239-239
    t_av_match_list: av_match_list, 61 instructions at 0x873f0, libavutil/avstring.c:447-463
    t_av_dict_iterate: av_dict_iterate, 14 instructions at 0x874e4, libavutil/dict.c:48-59
    t_av_dict_get: av_dict_get, 71 instructions at 0x8751c, libavutil/dict.c:48-85,libavutil/avstring.h:229-229
    t_av_dict_set: av_dict_set, 197 instructions at 0x87638, libavutil/dict.c:89-178
    t_av_dict_set_int: av_dict_set_int, 26 instructions at 0x8794c, libavutil/dict.c:182-186
    t_av_dict_parse_string: av_dict_parse_string, 74 instructions at 0x879b4, libavutil/dict.c:193-234
    t_av_dict_free: av_dict_free, 30 instructions at 0x87adc, libavutil/dict.c:237-247
    t_av_dict_copy: av_dict_copy, 129 instructions at 0x87b54, libavutil/dict.c:48-284
    t_av_parse_ratio: av_parse_ratio, 62 instructions at 0x87d58, libavutil/parseutils.c:47-64
    t_av_parse_video_size: av_parse_video_size, 70 instructions at 0x87e50, libavutil/parseutils.c:151-179
    t_av_parse_video_rate: av_parse_video_rate, 59 instructions at 0x87f68, libavutil/parseutils.c:182-202
    t_av_parse_color: av_parse_color, 199 instructions at 0x88054, libavutil/parseutils.c:361-437
    t_color_table_compare: color_table_compare, 2 instructions at 0x88370, libavutil/parseutils.c:354-354
    t_av_small_strptime: av_small_strptime, 290 instructions at 0x88378, libavutil/parseutils.c:463-571,libavutil/avstring.h:204-220
    t_av_parse_time: av_parse_time, 433 instructions at 0x88800, libavutil/parseutils.c:577-754,libavutil/avstring.h:204-220
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_ffstring_read : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x869a4%Z 43%nat TEmpty.
Lemma t_ffstring_read_ok : table_ok Plain.M.loaded_segments t_ffstring_read.
Proof.
  assert (E : t_ffstring_read = build_table Plain.M.loaded_segments 0x869a4%Z 43%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ffshgetc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x86a50%Z 64%nat TEmpty.
Lemma t_ffshgetc_ok : table_ok Plain.M.loaded_segments t_ffshgetc.
Proof.
  assert (E : t_ffshgetc = build_table Plain.M.loaded_segments 0x86a50%Z 64%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_scanexp__avsscanf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x86b50%Z 125%nat TEmpty.
Lemma t_scanexp__avsscanf_ok : table_ok Plain.M.loaded_segments t_scanexp__avsscanf.
Proof.
  assert (E : t_scanexp__avsscanf = build_table Plain.M.loaded_segments 0x86b50%Z 125%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strlcpy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x86d44%Z 41%nat TEmpty.
Lemma t_av_strlcpy_ok : table_ok Plain.M.loaded_segments t_av_strlcpy.
Proof.
  assert (E : t_av_strlcpy = build_table Plain.M.loaded_segments 0x86d44%Z 41%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strlcatf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x86ee4%Z 36%nat TEmpty.
Lemma t_av_strlcatf_ok : table_ok Plain.M.loaded_segments t_av_strlcatf.
Proof.
  assert (E : t_av_strlcatf = build_table Plain.M.loaded_segments 0x86ee4%Z 36%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_token : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x86f74%Z 114%nat TEmpty.
Lemma t_av_get_token_ok : table_ok Plain.M.loaded_segments t_av_get_token.
Proof.
  assert (E : t_av_get_token = build_table Plain.M.loaded_segments 0x86f74%Z 114%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strtok : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8713c%Z 42%nat TEmpty.
Lemma t_av_strtok_ok : table_ok Plain.M.loaded_segments t_av_strtok.
Proof.
  assert (E : t_av_strtok = build_table Plain.M.loaded_segments 0x8713c%Z 42%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strcasecmp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x871e4%Z 16%nat TEmpty.
Lemma t_av_strcasecmp_ok : table_ok Plain.M.loaded_segments t_av_strcasecmp.
Proof.
  assert (E : t_av_strcasecmp = build_table Plain.M.loaded_segments 0x871e4%Z 16%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strncasecmp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87224%Z 22%nat TEmpty.
Lemma t_av_strncasecmp_ok : table_ok Plain.M.loaded_segments t_av_strncasecmp.
Proof.
  assert (E : t_av_strncasecmp = build_table Plain.M.loaded_segments 0x87224%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_match_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8727c%Z 93%nat TEmpty.
Lemma t_av_match_name_ok : table_ok Plain.M.loaded_segments t_av_match_name.
Proof.
  assert (E : t_av_match_name = build_table Plain.M.loaded_segments 0x8727c%Z 93%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_match_list : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x873f0%Z 61%nat TEmpty.
Lemma t_av_match_list_ok : table_ok Plain.M.loaded_segments t_av_match_list.
Proof.
  assert (E : t_av_match_list = build_table Plain.M.loaded_segments 0x873f0%Z 61%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_iterate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x874e4%Z 14%nat TEmpty.
Lemma t_av_dict_iterate_ok : table_ok Plain.M.loaded_segments t_av_dict_iterate.
Proof.
  assert (E : t_av_dict_iterate = build_table Plain.M.loaded_segments 0x874e4%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_get : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8751c%Z 71%nat TEmpty.
Lemma t_av_dict_get_ok : table_ok Plain.M.loaded_segments t_av_dict_get.
Proof.
  assert (E : t_av_dict_get = build_table Plain.M.loaded_segments 0x8751c%Z 71%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_set : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87638%Z 197%nat TEmpty.
Lemma t_av_dict_set_ok : table_ok Plain.M.loaded_segments t_av_dict_set.
Proof.
  assert (E : t_av_dict_set = build_table Plain.M.loaded_segments 0x87638%Z 197%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_set_int : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8794c%Z 26%nat TEmpty.
Lemma t_av_dict_set_int_ok : table_ok Plain.M.loaded_segments t_av_dict_set_int.
Proof.
  assert (E : t_av_dict_set_int = build_table Plain.M.loaded_segments 0x8794c%Z 26%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_parse_string : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x879b4%Z 74%nat TEmpty.
Lemma t_av_dict_parse_string_ok : table_ok Plain.M.loaded_segments t_av_dict_parse_string.
Proof.
  assert (E : t_av_dict_parse_string = build_table Plain.M.loaded_segments 0x879b4%Z 74%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87adc%Z 30%nat TEmpty.
Lemma t_av_dict_free_ok : table_ok Plain.M.loaded_segments t_av_dict_free.
Proof.
  assert (E : t_av_dict_free = build_table Plain.M.loaded_segments 0x87adc%Z 30%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_dict_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87b54%Z 129%nat TEmpty.
Lemma t_av_dict_copy_ok : table_ok Plain.M.loaded_segments t_av_dict_copy.
Proof.
  assert (E : t_av_dict_copy = build_table Plain.M.loaded_segments 0x87b54%Z 129%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parse_ratio : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87d58%Z 62%nat TEmpty.
Lemma t_av_parse_ratio_ok : table_ok Plain.M.loaded_segments t_av_parse_ratio.
Proof.
  assert (E : t_av_parse_ratio = build_table Plain.M.loaded_segments 0x87d58%Z 62%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parse_video_size : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87e50%Z 70%nat TEmpty.
Lemma t_av_parse_video_size_ok : table_ok Plain.M.loaded_segments t_av_parse_video_size.
Proof.
  assert (E : t_av_parse_video_size = build_table Plain.M.loaded_segments 0x87e50%Z 70%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parse_video_rate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x87f68%Z 59%nat TEmpty.
Lemma t_av_parse_video_rate_ok : table_ok Plain.M.loaded_segments t_av_parse_video_rate.
Proof.
  assert (E : t_av_parse_video_rate = build_table Plain.M.loaded_segments 0x87f68%Z 59%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parse_color : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x88054%Z 199%nat TEmpty.
Lemma t_av_parse_color_ok : table_ok Plain.M.loaded_segments t_av_parse_color.
Proof.
  assert (E : t_av_parse_color = build_table Plain.M.loaded_segments 0x88054%Z 199%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_color_table_compare : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x88370%Z 2%nat TEmpty.
Lemma t_color_table_compare_ok : table_ok Plain.M.loaded_segments t_color_table_compare.
Proof.
  assert (E : t_color_table_compare = build_table Plain.M.loaded_segments 0x88370%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_small_strptime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x88378%Z 290%nat TEmpty.
Lemma t_av_small_strptime_ok : table_ok Plain.M.loaded_segments t_av_small_strptime.
Proof.
  assert (E : t_av_small_strptime = build_table Plain.M.loaded_segments 0x88378%Z 290%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_parse_time : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x88800%Z 433%nat TEmpty.
Lemma t_av_parse_time_ok : table_ok Plain.M.loaded_segments t_av_parse_time.
Proof.
  assert (E : t_av_parse_time = build_table Plain.M.loaded_segments 0x88800%Z 433%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
