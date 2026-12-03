(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 23 functions, 2088 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_opt_get_key_value: av_opt_get_key_value, 112 instructions at 0x7f8e0, libavutil/opt.c:1921-1975
    t_av_opt_set_from_string: av_opt_set_from_string, 170 instructions at 0x7faa0, libavutil/opt.c:897-2027,libavutil/error.h:114-114
    t_av_opt_free: av_opt_free, 67 instructions at 0x7fd48, libavutil/opt.c:50-2040
    t_opt_free_array: opt_free_array, 70 instructions at 0x7fe54, libavutil/opt.c:119-155
    t_av_opt_set_dict2: av_opt_set_dict2, 87 instructions at 0x7ff6c, libavutil/opt.c:897-2064
    t_av_opt_copy: av_opt_copy, 157 instructions at 0x800c8, libavutil/opt.c:53-2250
    t_opt_copy_elem: opt_copy_elem, 113 instructions at 0x8033c, libavutil/opt.c:2139-2190
    t_set_string_fmt: set_string_fmt, 98 instructions at 0x80500, libavutil/opt.c:618-660
    t_get_pix_fmt: get_pix_fmt, 1 instructions at 0x80688, libavutil/opt.c:664-664
    t_get_sample_fmt: get_sample_fmt, 1 instructions at 0x8068c, libavutil/opt.c:676-676
    t_av_default_item_name: av_default_item_name, 3 instructions at 0x80690, libavutil/log.c:249-249
    t_format_line: format_line, 289 instructions at 0x8069c, libavutil/log.c:266-365
    t_av_log_default_callback: av_log_default_callback, 255 instructions at 0x80b20, libavutil/log.c:258-444,libavutil/common.h:183-183
    t_colored_fputs: colored_fputs, 77 instructions at 0x80f1c, libavutil/log.c:156-245
    t_av_log: av_log, 33 instructions at 0x81050, libavutil/log.c:449-474
    t_av_log_set_level: av_log_set_level, 3 instructions at 0x81174, libavutil/log.c:484-485
    t_ansi_fputs: ansi_fputs, 60 instructions at 0x812f0, libavutil/log.c:190-216
    t_av_bprint_init: av_bprint_init, 58 instructions at 0x813e0, libavutil/bprint.c:44-82
    t_av_bprint_init_for_buffer: av_bprint_init_for_buffer, 13 instructions at 0x814c8, libavutil/bprint.c:71-96
    t_av_vbprintf: av_vbprintf, 106 instructions at 0x814fc, libavutil/bprint.c:40-119,libavutil/bprint.h:220-220
    t_av_bprintf: av_bprintf, 14 instructions at 0x816a4, libavutil/bprint.c:122-127
    t_av_bprint_chars: av_bprint_chars, 119 instructions at 0x816dc, libavutil/bprint.c:40-145
    t_av_bprint_strftime: av_bprint_strftime, 182 instructions at 0x818b8, libavutil/bprint.c:40-215,libavutil/bprint.h:220-220
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_opt_get_key_value : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7f8e0%Z 112%nat TEmpty.
Lemma t_av_opt_get_key_value_ok : table_ok Plain.M.loaded_segments t_av_opt_get_key_value.
Proof.
  assert (E : t_av_opt_get_key_value = build_table Plain.M.loaded_segments 0x7f8e0%Z 112%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_set_from_string : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7faa0%Z 170%nat TEmpty.
Lemma t_av_opt_set_from_string_ok : table_ok Plain.M.loaded_segments t_av_opt_set_from_string.
Proof.
  assert (E : t_av_opt_set_from_string = build_table Plain.M.loaded_segments 0x7faa0%Z 170%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7fd48%Z 67%nat TEmpty.
Lemma t_av_opt_free_ok : table_ok Plain.M.loaded_segments t_av_opt_free.
Proof.
  assert (E : t_av_opt_free = build_table Plain.M.loaded_segments 0x7fd48%Z 67%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_opt_free_array : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7fe54%Z 70%nat TEmpty.
Lemma t_opt_free_array_ok : table_ok Plain.M.loaded_segments t_opt_free_array.
Proof.
  assert (E : t_opt_free_array = build_table Plain.M.loaded_segments 0x7fe54%Z 70%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_set_dict2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7ff6c%Z 87%nat TEmpty.
Lemma t_av_opt_set_dict2_ok : table_ok Plain.M.loaded_segments t_av_opt_set_dict2.
Proof.
  assert (E : t_av_opt_set_dict2 = build_table Plain.M.loaded_segments 0x7ff6c%Z 87%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x800c8%Z 157%nat TEmpty.
Lemma t_av_opt_copy_ok : table_ok Plain.M.loaded_segments t_av_opt_copy.
Proof.
  assert (E : t_av_opt_copy = build_table Plain.M.loaded_segments 0x800c8%Z 157%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_opt_copy_elem : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8033c%Z 113%nat TEmpty.
Lemma t_opt_copy_elem_ok : table_ok Plain.M.loaded_segments t_opt_copy_elem.
Proof.
  assert (E : t_opt_copy_elem = build_table Plain.M.loaded_segments 0x8033c%Z 113%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_set_string_fmt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x80500%Z 98%nat TEmpty.
Lemma t_set_string_fmt_ok : table_ok Plain.M.loaded_segments t_set_string_fmt.
Proof.
  assert (E : t_set_string_fmt = build_table Plain.M.loaded_segments 0x80500%Z 98%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_get_pix_fmt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x80688%Z 1%nat TEmpty.
Lemma t_get_pix_fmt_ok : table_ok Plain.M.loaded_segments t_get_pix_fmt.
Proof.
  assert (E : t_get_pix_fmt = build_table Plain.M.loaded_segments 0x80688%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_get_sample_fmt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8068c%Z 1%nat TEmpty.
Lemma t_get_sample_fmt_ok : table_ok Plain.M.loaded_segments t_get_sample_fmt.
Proof.
  assert (E : t_get_sample_fmt = build_table Plain.M.loaded_segments 0x8068c%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_default_item_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x80690%Z 3%nat TEmpty.
Lemma t_av_default_item_name_ok : table_ok Plain.M.loaded_segments t_av_default_item_name.
Proof.
  assert (E : t_av_default_item_name = build_table Plain.M.loaded_segments 0x80690%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_format_line : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8069c%Z 289%nat TEmpty.
Lemma t_format_line_ok : table_ok Plain.M.loaded_segments t_format_line.
Proof.
  assert (E : t_format_line = build_table Plain.M.loaded_segments 0x8069c%Z 289%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_log_default_callback : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x80b20%Z 255%nat TEmpty.
Lemma t_av_log_default_callback_ok : table_ok Plain.M.loaded_segments t_av_log_default_callback.
Proof.
  assert (E : t_av_log_default_callback = build_table Plain.M.loaded_segments 0x80b20%Z 255%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_colored_fputs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x80f1c%Z 77%nat TEmpty.
Lemma t_colored_fputs_ok : table_ok Plain.M.loaded_segments t_colored_fputs.
Proof.
  assert (E : t_colored_fputs = build_table Plain.M.loaded_segments 0x80f1c%Z 77%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_log : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81050%Z 33%nat TEmpty.
Lemma t_av_log_ok : table_ok Plain.M.loaded_segments t_av_log.
Proof.
  assert (E : t_av_log = build_table Plain.M.loaded_segments 0x81050%Z 33%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_log_set_level : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x81174%Z 3%nat TEmpty.
Lemma t_av_log_set_level_ok : table_ok Plain.M.loaded_segments t_av_log_set_level.
Proof.
  assert (E : t_av_log_set_level = build_table Plain.M.loaded_segments 0x81174%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ansi_fputs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x812f0%Z 60%nat TEmpty.
Lemma t_ansi_fputs_ok : table_ok Plain.M.loaded_segments t_ansi_fputs.
Proof.
  assert (E : t_ansi_fputs = build_table Plain.M.loaded_segments 0x812f0%Z 60%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bprint_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x813e0%Z 58%nat TEmpty.
Lemma t_av_bprint_init_ok : table_ok Plain.M.loaded_segments t_av_bprint_init.
Proof.
  assert (E : t_av_bprint_init = build_table Plain.M.loaded_segments 0x813e0%Z 58%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bprint_init_for_buffer : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x814c8%Z 13%nat TEmpty.
Lemma t_av_bprint_init_for_buffer_ok : table_ok Plain.M.loaded_segments t_av_bprint_init_for_buffer.
Proof.
  assert (E : t_av_bprint_init_for_buffer = build_table Plain.M.loaded_segments 0x814c8%Z 13%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_vbprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x814fc%Z 106%nat TEmpty.
Lemma t_av_vbprintf_ok : table_ok Plain.M.loaded_segments t_av_vbprintf.
Proof.
  assert (E : t_av_vbprintf = build_table Plain.M.loaded_segments 0x814fc%Z 106%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x816a4%Z 14%nat TEmpty.
Lemma t_av_bprintf_ok : table_ok Plain.M.loaded_segments t_av_bprintf.
Proof.
  assert (E : t_av_bprintf = build_table Plain.M.loaded_segments 0x816a4%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bprint_chars : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x816dc%Z 119%nat TEmpty.
Lemma t_av_bprint_chars_ok : table_ok Plain.M.loaded_segments t_av_bprint_chars.
Proof.
  assert (E : t_av_bprint_chars = build_table Plain.M.loaded_segments 0x816dc%Z 119%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_bprint_strftime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x818b8%Z 182%nat TEmpty.
Lemma t_av_bprint_strftime_ok : table_ok Plain.M.loaded_segments t_av_bprint_strftime.
Proof.
  assert (E : t_av_bprint_strftime = build_table Plain.M.loaded_segments 0x818b8%Z 182%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
