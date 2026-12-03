(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 21 functions, 3190 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t___unlockfile: __unlockfile, 24 instructions at 0x1bde8c, no line table
    t_fprintf: fprintf, 25 instructions at 0x1bdeec, no line table
    t_fputs: fputs (also fputs_unlocked), 23 instructions at 0x1bdf50, no line table
    t_fread: fread (also fread_unlocked), 79 instructions at 0x1bdfac, no line table
    t___toread: __toread, 37 instructions at 0x1be0e8, no line table
    t___stdio_exit: __stdio_exit (also __stdio_exit_needed), 105 instructions at 0x1be17c, no line table
    t___fwritex: __fwritex, 78 instructions at 0x1be320, no line table
    t_fwrite: fwrite (also fwrite_unlocked), 46 instructions at 0x1be458, no line table
    t___towrite: __towrite, 21 instructions at 0x1be510, no line table
    t___ofl_lock: __ofl_lock, 12 instructions at 0x1be564, no line table
    t___ofl_unlock: __ofl_unlock, 3 instructions at 0x1be594, no line table
    t___ofl_add: __ofl_add, 16 instructions at 0x1be5a0, no line table
    t_setvbuf: setvbuf, 28 instructions at 0x1be5e0, no line table
    t_snprintf: snprintf, 24 instructions at 0x1be650, no line table
    t_sscanf: sscanf (also __isoc99_sscanf), 25 instructions at 0x1be6b0, no line table
    t___stdout_write: __stdout_write, 40 instructions at 0x1be714, no line table
    t_vfprintf: vfprintf, 108 instructions at 0x1be7b4, no line table
    t_printf_core: printf_core, 908 instructions at 0x1be964, no line table
    t_pop_arg: pop_arg, 77 instructions at 0x1bf794, no line table
    t_pad: pad, 53 instructions at 0x1bf8c8, no line table
    t_fmt_fp: fmt_fp, 1458 instructions at 0x1bf99c, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t___unlockfile : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bde8c%Z 24%nat TEmpty.
Lemma t___unlockfile_ok : table_ok Plain.M.loaded_segments t___unlockfile.
Proof.
  assert (E : t___unlockfile = build_table Plain.M.loaded_segments 0x1bde8c%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdeec%Z 25%nat TEmpty.
Lemma t_fprintf_ok : table_ok Plain.M.loaded_segments t_fprintf.
Proof.
  assert (E : t_fprintf = build_table Plain.M.loaded_segments 0x1bdeec%Z 25%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fputs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdf50%Z 23%nat TEmpty.
Lemma t_fputs_ok : table_ok Plain.M.loaded_segments t_fputs.
Proof.
  assert (E : t_fputs = build_table Plain.M.loaded_segments 0x1bdf50%Z 23%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fread : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdfac%Z 79%nat TEmpty.
Lemma t_fread_ok : table_ok Plain.M.loaded_segments t_fread.
Proof.
  assert (E : t_fread = build_table Plain.M.loaded_segments 0x1bdfac%Z 79%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___toread : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be0e8%Z 37%nat TEmpty.
Lemma t___toread_ok : table_ok Plain.M.loaded_segments t___toread.
Proof.
  assert (E : t___toread = build_table Plain.M.loaded_segments 0x1be0e8%Z 37%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stdio_exit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be17c%Z 105%nat TEmpty.
Lemma t___stdio_exit_ok : table_ok Plain.M.loaded_segments t___stdio_exit.
Proof.
  assert (E : t___stdio_exit = build_table Plain.M.loaded_segments 0x1be17c%Z 105%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___fwritex : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be320%Z 78%nat TEmpty.
Lemma t___fwritex_ok : table_ok Plain.M.loaded_segments t___fwritex.
Proof.
  assert (E : t___fwritex = build_table Plain.M.loaded_segments 0x1be320%Z 78%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fwrite : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be458%Z 46%nat TEmpty.
Lemma t_fwrite_ok : table_ok Plain.M.loaded_segments t_fwrite.
Proof.
  assert (E : t_fwrite = build_table Plain.M.loaded_segments 0x1be458%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___towrite : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be510%Z 21%nat TEmpty.
Lemma t___towrite_ok : table_ok Plain.M.loaded_segments t___towrite.
Proof.
  assert (E : t___towrite = build_table Plain.M.loaded_segments 0x1be510%Z 21%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___ofl_lock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be564%Z 12%nat TEmpty.
Lemma t___ofl_lock_ok : table_ok Plain.M.loaded_segments t___ofl_lock.
Proof.
  assert (E : t___ofl_lock = build_table Plain.M.loaded_segments 0x1be564%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___ofl_unlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be594%Z 3%nat TEmpty.
Lemma t___ofl_unlock_ok : table_ok Plain.M.loaded_segments t___ofl_unlock.
Proof.
  assert (E : t___ofl_unlock = build_table Plain.M.loaded_segments 0x1be594%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___ofl_add : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be5a0%Z 16%nat TEmpty.
Lemma t___ofl_add_ok : table_ok Plain.M.loaded_segments t___ofl_add.
Proof.
  assert (E : t___ofl_add = build_table Plain.M.loaded_segments 0x1be5a0%Z 16%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_setvbuf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be5e0%Z 28%nat TEmpty.
Lemma t_setvbuf_ok : table_ok Plain.M.loaded_segments t_setvbuf.
Proof.
  assert (E : t_setvbuf = build_table Plain.M.loaded_segments 0x1be5e0%Z 28%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_snprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be650%Z 24%nat TEmpty.
Lemma t_snprintf_ok : table_ok Plain.M.loaded_segments t_snprintf.
Proof.
  assert (E : t_snprintf = build_table Plain.M.loaded_segments 0x1be650%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sscanf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be6b0%Z 25%nat TEmpty.
Lemma t_sscanf_ok : table_ok Plain.M.loaded_segments t_sscanf.
Proof.
  assert (E : t_sscanf = build_table Plain.M.loaded_segments 0x1be6b0%Z 25%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stdout_write : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be714%Z 40%nat TEmpty.
Lemma t___stdout_write_ok : table_ok Plain.M.loaded_segments t___stdout_write.
Proof.
  assert (E : t___stdout_write = build_table Plain.M.loaded_segments 0x1be714%Z 40%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_vfprintf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be7b4%Z 108%nat TEmpty.
Lemma t_vfprintf_ok : table_ok Plain.M.loaded_segments t_vfprintf.
Proof.
  assert (E : t_vfprintf = build_table Plain.M.loaded_segments 0x1be7b4%Z 108%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_printf_core : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1be964%Z 908%nat TEmpty.
Lemma t_printf_core_ok : table_ok Plain.M.loaded_segments t_printf_core.
Proof.
  assert (E : t_printf_core = build_table Plain.M.loaded_segments 0x1be964%Z 908%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pop_arg : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bf794%Z 77%nat TEmpty.
Lemma t_pop_arg_ok : table_ok Plain.M.loaded_segments t_pop_arg.
Proof.
  assert (E : t_pop_arg = build_table Plain.M.loaded_segments 0x1bf794%Z 77%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pad : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bf8c8%Z 53%nat TEmpty.
Lemma t_pad_ok : table_ok Plain.M.loaded_segments t_pad.
Proof.
  assert (E : t_pad = build_table Plain.M.loaded_segments 0x1bf8c8%Z 53%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fmt_fp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bf99c%Z 1458%nat TEmpty.
Lemma t_fmt_fp_ok : table_ok Plain.M.loaded_segments t_fmt_fp.
Proof.
  assert (E : t_fmt_fp = build_table Plain.M.loaded_segments 0x1bf99c%Z 1458%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
