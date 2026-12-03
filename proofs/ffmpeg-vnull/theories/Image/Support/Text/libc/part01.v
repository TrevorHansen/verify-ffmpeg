(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 28 functions, 1952 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t__start: _start, 7 instructions at 0x7bc58, no line table
    t__start_c: _start_c, 12 instructions at 0x7bc74, no line table
    t___do_init: __do_init, 29 instructions at 0x7bca4, no line table
    t___do_fini: __do_fini, 37 instructions at 0x7bd18, no line table
    t___addtf3: __addtf3, 499 instructions at 0x1b4074, no line table
    t___fe_getround: __fe_getround, 12 instructions at 0x1b4840, no line table
    t___fe_raise_inexact: __fe_raise_inexact, 3 instructions at 0x1b4870, no line table
    t___extenddftf2: __extenddftf2, 100 instructions at 0x1b487c, no line table
    t___floatunsitf: __floatunsitf, 59 instructions at 0x1b4a0c, no line table
    t___multf3: __multf3, 448 instructions at 0x1b4af8, no line table
    t___trunctfdf2: __trunctfdf2, 122 instructions at 0x1b51f8, no line table
    t__init: _init (also dummy), 1 instructions at 0x1b53e0, no line table
    t___init_libc: __init_libc, 139 instructions at 0x1b53e4, no line table
    t_libc_start_init: libc_start_init (also __libc_start_init), 19 instructions at 0x1b5610, no line table
    t___libc_start_main: __libc_start_main, 24 instructions at 0x1b565c, no line table
    t_libc_start_main_stage2: libc_start_main_stage2, 18 instructions at 0x1b56bc, no line table
    t___copy_tls: __copy_tls, 54 instructions at 0x1b5704, no line table
    t___init_tls: __init_tls (also static_init_tls), 172 instructions at 0x1b57dc, no line table
    t___errno_location: __errno_location (also ___errno_location), 3 instructions at 0x1b5a8c, no line table
    t_abort: abort, 37 instructions at 0x1b5a98, no line table
    t__Exit: _Exit, 7 instructions at 0x1b5b2c, no line table
    t___funcs_on_exit: __funcs_on_exit, 50 instructions at 0x1b5b48, no line table
    t___cxa_finalize: __cxa_finalize, 1 instructions at 0x1b5c10, no line table
    t_atexit: atexit, 49 instructions at 0x1b5c14, no line table
    t_call: call, 1 instructions at 0x1b5cd8, no line table
    t__fini: _fini (also dummy), 1 instructions at 0x1b5cdc, no line table
    t_libc_exit_fini: libc_exit_fini (also __libc_exit_fini), 19 instructions at 0x1b5ce0, no line table
    t_exit: exit, 29 instructions at 0x1b5d2c, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t__start : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7bc58%Z 7%nat TEmpty.
Lemma t__start_ok : table_ok Plain.M.loaded_segments t__start.
Proof.
  assert (E : t__start = build_table Plain.M.loaded_segments 0x7bc58%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t__start_c : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7bc74%Z 12%nat TEmpty.
Lemma t__start_c_ok : table_ok Plain.M.loaded_segments t__start_c.
Proof.
  assert (E : t__start_c = build_table Plain.M.loaded_segments 0x7bc74%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___do_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7bca4%Z 29%nat TEmpty.
Lemma t___do_init_ok : table_ok Plain.M.loaded_segments t___do_init.
Proof.
  assert (E : t___do_init = build_table Plain.M.loaded_segments 0x7bca4%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___do_fini : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7bd18%Z 37%nat TEmpty.
Lemma t___do_fini_ok : table_ok Plain.M.loaded_segments t___do_fini.
Proof.
  assert (E : t___do_fini = build_table Plain.M.loaded_segments 0x7bd18%Z 37%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___addtf3 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b4074%Z 499%nat TEmpty.
Lemma t___addtf3_ok : table_ok Plain.M.loaded_segments t___addtf3.
Proof.
  assert (E : t___addtf3 = build_table Plain.M.loaded_segments 0x1b4074%Z 499%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___fe_getround : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b4840%Z 12%nat TEmpty.
Lemma t___fe_getround_ok : table_ok Plain.M.loaded_segments t___fe_getround.
Proof.
  assert (E : t___fe_getround = build_table Plain.M.loaded_segments 0x1b4840%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___fe_raise_inexact : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b4870%Z 3%nat TEmpty.
Lemma t___fe_raise_inexact_ok : table_ok Plain.M.loaded_segments t___fe_raise_inexact.
Proof.
  assert (E : t___fe_raise_inexact = build_table Plain.M.loaded_segments 0x1b4870%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___extenddftf2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b487c%Z 100%nat TEmpty.
Lemma t___extenddftf2_ok : table_ok Plain.M.loaded_segments t___extenddftf2.
Proof.
  assert (E : t___extenddftf2 = build_table Plain.M.loaded_segments 0x1b487c%Z 100%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___floatunsitf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b4a0c%Z 59%nat TEmpty.
Lemma t___floatunsitf_ok : table_ok Plain.M.loaded_segments t___floatunsitf.
Proof.
  assert (E : t___floatunsitf = build_table Plain.M.loaded_segments 0x1b4a0c%Z 59%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___multf3 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b4af8%Z 448%nat TEmpty.
Lemma t___multf3_ok : table_ok Plain.M.loaded_segments t___multf3.
Proof.
  assert (E : t___multf3 = build_table Plain.M.loaded_segments 0x1b4af8%Z 448%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___trunctfdf2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b51f8%Z 122%nat TEmpty.
Lemma t___trunctfdf2_ok : table_ok Plain.M.loaded_segments t___trunctfdf2.
Proof.
  assert (E : t___trunctfdf2 = build_table Plain.M.loaded_segments 0x1b51f8%Z 122%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t__init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b53e0%Z 1%nat TEmpty.
Lemma t__init_ok : table_ok Plain.M.loaded_segments t__init.
Proof.
  assert (E : t__init = build_table Plain.M.loaded_segments 0x1b53e0%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___init_libc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b53e4%Z 139%nat TEmpty.
Lemma t___init_libc_ok : table_ok Plain.M.loaded_segments t___init_libc.
Proof.
  assert (E : t___init_libc = build_table Plain.M.loaded_segments 0x1b53e4%Z 139%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_libc_start_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5610%Z 19%nat TEmpty.
Lemma t_libc_start_init_ok : table_ok Plain.M.loaded_segments t_libc_start_init.
Proof.
  assert (E : t_libc_start_init = build_table Plain.M.loaded_segments 0x1b5610%Z 19%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___libc_start_main : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b565c%Z 24%nat TEmpty.
Lemma t___libc_start_main_ok : table_ok Plain.M.loaded_segments t___libc_start_main.
Proof.
  assert (E : t___libc_start_main = build_table Plain.M.loaded_segments 0x1b565c%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_libc_start_main_stage2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b56bc%Z 18%nat TEmpty.
Lemma t_libc_start_main_stage2_ok : table_ok Plain.M.loaded_segments t_libc_start_main_stage2.
Proof.
  assert (E : t_libc_start_main_stage2 = build_table Plain.M.loaded_segments 0x1b56bc%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___copy_tls : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5704%Z 54%nat TEmpty.
Lemma t___copy_tls_ok : table_ok Plain.M.loaded_segments t___copy_tls.
Proof.
  assert (E : t___copy_tls = build_table Plain.M.loaded_segments 0x1b5704%Z 54%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___init_tls : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b57dc%Z 172%nat TEmpty.
Lemma t___init_tls_ok : table_ok Plain.M.loaded_segments t___init_tls.
Proof.
  assert (E : t___init_tls = build_table Plain.M.loaded_segments 0x1b57dc%Z 172%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___errno_location : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5a8c%Z 3%nat TEmpty.
Lemma t___errno_location_ok : table_ok Plain.M.loaded_segments t___errno_location.
Proof.
  assert (E : t___errno_location = build_table Plain.M.loaded_segments 0x1b5a8c%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_abort : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5a98%Z 37%nat TEmpty.
Lemma t_abort_ok : table_ok Plain.M.loaded_segments t_abort.
Proof.
  assert (E : t_abort = build_table Plain.M.loaded_segments 0x1b5a98%Z 37%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t__Exit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5b2c%Z 7%nat TEmpty.
Lemma t__Exit_ok : table_ok Plain.M.loaded_segments t__Exit.
Proof.
  assert (E : t__Exit = build_table Plain.M.loaded_segments 0x1b5b2c%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___funcs_on_exit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5b48%Z 50%nat TEmpty.
Lemma t___funcs_on_exit_ok : table_ok Plain.M.loaded_segments t___funcs_on_exit.
Proof.
  assert (E : t___funcs_on_exit = build_table Plain.M.loaded_segments 0x1b5b48%Z 50%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___cxa_finalize : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5c10%Z 1%nat TEmpty.
Lemma t___cxa_finalize_ok : table_ok Plain.M.loaded_segments t___cxa_finalize.
Proof.
  assert (E : t___cxa_finalize = build_table Plain.M.loaded_segments 0x1b5c10%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_atexit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5c14%Z 49%nat TEmpty.
Lemma t_atexit_ok : table_ok Plain.M.loaded_segments t_atexit.
Proof.
  assert (E : t_atexit = build_table Plain.M.loaded_segments 0x1b5c14%Z 49%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_call : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5cd8%Z 1%nat TEmpty.
Lemma t_call_ok : table_ok Plain.M.loaded_segments t_call.
Proof.
  assert (E : t_call = build_table Plain.M.loaded_segments 0x1b5cd8%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t__fini : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5cdc%Z 1%nat TEmpty.
Lemma t__fini_ok : table_ok Plain.M.loaded_segments t__fini.
Proof.
  assert (E : t__fini = build_table Plain.M.loaded_segments 0x1b5cdc%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_libc_exit_fini : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5ce0%Z 19%nat TEmpty.
Lemma t_libc_exit_fini_ok : table_ok Plain.M.loaded_segments t_libc_exit_fini.
Proof.
  assert (E : t_libc_exit_fini = build_table Plain.M.loaded_segments 0x1b5ce0%Z 19%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_exit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b5d2c%Z 29%nat TEmpty.
Lemma t_exit_ok : table_ok Plain.M.loaded_segments t_exit.
Proof.
  assert (E : t_exit = build_table Plain.M.loaded_segments 0x1b5d2c%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
