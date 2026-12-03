(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 7 functions, 319 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_main: main, 191 instructions at 0x7bdac, src/cli.c:152-223,src/grow_buf.h:18-21
    t_target_alloc_init: target_alloc_init, 1 instructions at 0x7c0a8, src/ossfuzz_adapter.h:215-215
    t_target_alloc_count: target_alloc_count, 2 instructions at 0x7c0ac, src/ossfuzz_adapter.h:216-216
    t_target_run: target_run, 90 instructions at 0x7c0b4, src/ossfuzz_adapter.h:266-354
    t_oft_exit_guard: oft_exit_guard, 14 instructions at 0x7c21c, src/ossfuzz_adapter.h:306-308
    t_emit_printf: emit_printf, 19 instructions at 0x7c254, src/emit.h:53-59
    t___wrap_getenv: __wrap_getenv, 2 instructions at 0x1b406c, src/wrap_getenv.c:48-48
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_main : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7bdac%Z 191%nat TEmpty.
Lemma t_main_ok : table_ok Plain.M.loaded_segments t_main.
Proof.
  assert (E : t_main = build_table Plain.M.loaded_segments 0x7bdac%Z 191%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_target_alloc_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7c0a8%Z 1%nat TEmpty.
Lemma t_target_alloc_init_ok : table_ok Plain.M.loaded_segments t_target_alloc_init.
Proof.
  assert (E : t_target_alloc_init = build_table Plain.M.loaded_segments 0x7c0a8%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_target_alloc_count : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7c0ac%Z 2%nat TEmpty.
Lemma t_target_alloc_count_ok : table_ok Plain.M.loaded_segments t_target_alloc_count.
Proof.
  assert (E : t_target_alloc_count = build_table Plain.M.loaded_segments 0x7c0ac%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_target_run : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7c0b4%Z 90%nat TEmpty.
Lemma t_target_run_ok : table_ok Plain.M.loaded_segments t_target_run.
Proof.
  assert (E : t_target_run = build_table Plain.M.loaded_segments 0x7c0b4%Z 90%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_oft_exit_guard : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7c21c%Z 14%nat TEmpty.
Lemma t_oft_exit_guard_ok : table_ok Plain.M.loaded_segments t_oft_exit_guard.
Proof.
  assert (E : t_oft_exit_guard = build_table Plain.M.loaded_segments 0x7c21c%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_emit_printf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7c254%Z 19%nat TEmpty.
Lemma t_emit_printf_ok : table_ok Plain.M.loaded_segments t_emit_printf.
Proof.
  assert (E : t_emit_printf = build_table Plain.M.loaded_segments 0x7c254%Z 19%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___wrap_getenv : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b406c%Z 2%nat TEmpty.
Lemma t___wrap_getenv_ok : table_ok Plain.M.loaded_segments t___wrap_getenv.
Proof.
  assert (E : t___wrap_getenv = build_table Plain.M.loaded_segments 0x1b406c%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
