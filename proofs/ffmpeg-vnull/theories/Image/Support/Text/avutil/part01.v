(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 17 functions, 2034 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_force_cpu_flags: av_force_cpu_flags, 3 instructions at 0x7d8e0, libavutil/cpu.c:106-107
    t_av_get_cpu_flags: av_get_cpu_flags, 8 instructions at 0x7d8ec, libavutil/cpu.c:111-116
    t_av_cpu_count: av_cpu_count, 48 instructions at 0x7d90c, libavutil/cpu.c:230-280
    t_av_opt_next: av_opt_next, 16 instructions at 0x7d9cc, libavutil/opt.c:50-58
    t_av_opt_set: av_opt_set, 32 instructions at 0x7da0c, libavutil/opt.c:892-903
    t_opt_set_init: opt_set_init, 120 instructions at 0x7da8c, libavutil/opt.c:168-224
    t_opt_set_array: opt_set_array, 237 instructions at 0x7dc6c, libavutil/opt.c:113-889
    t_opt_set_elem: opt_set_elem, 388 instructions at 0x7e020, libavutil/opt.c:410-805
    t_set_string_number: set_string_number, 365 instructions at 0x7e630, libavutil/opt.c:50-2074
    t_av_opt_find2: av_opt_find2, 133 instructions at 0x7ec18, libavutil/opt.c:53-2133
    t_av_opt_get_int: av_opt_get_int, 32 instructions at 0x7ee2c, libavutil/opt.c:1350-1362
    t_get_number: get_number, 69 instructions at 0x7eeac, libavutil/opt.c:236-1347
    t_double_to_rational: double_to_rational, 26 instructions at 0x7efc0, libavutil/opt.c:227-231
    t_av_opt_set_defaults: av_opt_set_defaults, 3 instructions at 0x7f028, libavutil/opt.c:1760-1760
    t_av_opt_set_defaults2: av_opt_set_defaults2, 270 instructions at 0x7f034, libavutil/opt.c:50-1844
    t_write_number: write_number, 181 instructions at 0x7f470, libavutil/opt.c:278-354
    t_set_string_binary: set_string_binary, 103 instructions at 0x7f744, libavutil/opt.c:357-406
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_force_cpu_flags : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d8e0%Z 3%nat TEmpty.
Lemma t_av_force_cpu_flags_ok : table_ok Plain.M.loaded_segments t_av_force_cpu_flags.
Proof.
  assert (E : t_av_force_cpu_flags = build_table Plain.M.loaded_segments 0x7d8e0%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_cpu_flags : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d8ec%Z 8%nat TEmpty.
Lemma t_av_get_cpu_flags_ok : table_ok Plain.M.loaded_segments t_av_get_cpu_flags.
Proof.
  assert (E : t_av_get_cpu_flags = build_table Plain.M.loaded_segments 0x7d8ec%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_cpu_count : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d90c%Z 48%nat TEmpty.
Lemma t_av_cpu_count_ok : table_ok Plain.M.loaded_segments t_av_cpu_count.
Proof.
  assert (E : t_av_cpu_count = build_table Plain.M.loaded_segments 0x7d90c%Z 48%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_next : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d9cc%Z 16%nat TEmpty.
Lemma t_av_opt_next_ok : table_ok Plain.M.loaded_segments t_av_opt_next.
Proof.
  assert (E : t_av_opt_next = build_table Plain.M.loaded_segments 0x7d9cc%Z 16%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_set : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7da0c%Z 32%nat TEmpty.
Lemma t_av_opt_set_ok : table_ok Plain.M.loaded_segments t_av_opt_set.
Proof.
  assert (E : t_av_opt_set = build_table Plain.M.loaded_segments 0x7da0c%Z 32%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_opt_set_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7da8c%Z 120%nat TEmpty.
Lemma t_opt_set_init_ok : table_ok Plain.M.loaded_segments t_opt_set_init.
Proof.
  assert (E : t_opt_set_init = build_table Plain.M.loaded_segments 0x7da8c%Z 120%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_opt_set_array : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7dc6c%Z 237%nat TEmpty.
Lemma t_opt_set_array_ok : table_ok Plain.M.loaded_segments t_opt_set_array.
Proof.
  assert (E : t_opt_set_array = build_table Plain.M.loaded_segments 0x7dc6c%Z 237%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_opt_set_elem : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7e020%Z 388%nat TEmpty.
Lemma t_opt_set_elem_ok : table_ok Plain.M.loaded_segments t_opt_set_elem.
Proof.
  assert (E : t_opt_set_elem = build_table Plain.M.loaded_segments 0x7e020%Z 388%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_set_string_number : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7e630%Z 378%nat TEmpty.
Lemma t_set_string_number_ok : table_ok Plain.M.loaded_segments t_set_string_number.
Proof.
  assert (E : t_set_string_number = build_table Plain.M.loaded_segments 0x7e630%Z 378%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_find2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7ec18%Z 133%nat TEmpty.
Lemma t_av_opt_find2_ok : table_ok Plain.M.loaded_segments t_av_opt_find2.
Proof.
  assert (E : t_av_opt_find2 = build_table Plain.M.loaded_segments 0x7ec18%Z 133%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_get_int : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7ee2c%Z 32%nat TEmpty.
Lemma t_av_opt_get_int_ok : table_ok Plain.M.loaded_segments t_av_opt_get_int.
Proof.
  assert (E : t_av_opt_get_int = build_table Plain.M.loaded_segments 0x7ee2c%Z 32%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_get_number : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7eeac%Z 69%nat TEmpty.
Lemma t_get_number_ok : table_ok Plain.M.loaded_segments t_get_number.
Proof.
  assert (E : t_get_number = build_table Plain.M.loaded_segments 0x7eeac%Z 69%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_double_to_rational : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7efc0%Z 26%nat TEmpty.
Lemma t_double_to_rational_ok : table_ok Plain.M.loaded_segments t_double_to_rational.
Proof.
  assert (E : t_double_to_rational = build_table Plain.M.loaded_segments 0x7efc0%Z 26%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_set_defaults : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7f028%Z 3%nat TEmpty.
Lemma t_av_opt_set_defaults_ok : table_ok Plain.M.loaded_segments t_av_opt_set_defaults.
Proof.
  assert (E : t_av_opt_set_defaults = build_table Plain.M.loaded_segments 0x7f028%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_opt_set_defaults2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7f034%Z 271%nat TEmpty.
Lemma t_av_opt_set_defaults2_ok : table_ok Plain.M.loaded_segments t_av_opt_set_defaults2.
Proof.
  assert (E : t_av_opt_set_defaults2 = build_table Plain.M.loaded_segments 0x7f034%Z 271%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_write_number : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7f470%Z 181%nat TEmpty.
Lemma t_write_number_ok : table_ok Plain.M.loaded_segments t_write_number.
Proof.
  assert (E : t_write_number = build_table Plain.M.loaded_segments 0x7f470%Z 181%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_set_string_binary : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7f744%Z 103%nat TEmpty.
Lemma t_set_string_binary_ok : table_ok Plain.M.loaded_segments t_set_string_binary.
Proof.
  assert (E : t_set_string_binary = build_table Plain.M.loaded_segments 0x7f744%Z 103%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
