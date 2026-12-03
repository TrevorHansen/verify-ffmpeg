(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 39 functions, 1987 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_frexp: frexp, 38 instructions at 0x1bbdb0, no line table
    t_hypot: hypot, 82 instructions at 0x1bbe48, no line table
    t_log: log, 130 instructions at 0x1bbf90, no line table
    t___math_divzero: __math_divzero, 13 instructions at 0x1bc198, no line table
    t___math_invalid: __math_invalid, 3 instructions at 0x1bc1cc, no line table
    t_pow: pow, 309 instructions at 0x1bc3a8, no line table
    t_checkint: checkint, 22 instructions at 0x1bc87c, no line table
    t_specialcase__440699: specialcase, 64 instructions at 0x1bc8d4, no line table
    t_fabs: fabs, 2 instructions at 0x1bc9d4, no line table
    t_sqrt: sqrt, 2 instructions at 0x1bc9dc, no line table
    t_scalbn: scalbn, 38 instructions at 0x1bc9e4, no line table
    t_sin: sin, 71 instructions at 0x1bca7c, no line table
    t_sinh: sinh, 54 instructions at 0x1bcb98, no line table
    t_tan: tan, 57 instructions at 0x1bcc70, no line table
    t___tan: __tan, 108 instructions at 0x1bcd54, no line table
    t_tanh: tanh, 69 instructions at 0x1bcf04, no line table
    t_mmap: mmap (also __mmap), 59 instructions at 0x1bd018, no line table
    t_mprotect: mprotect (also __mprotect), 18 instructions at 0x1bd104, no line table
    t_mremap: mremap (also __mremap), 53 instructions at 0x1bd14c, no line table
    t_munmap: munmap (also __munmap), 18 instructions at 0x1bd220, no line table
    t_mbrtowc: mbrtowc, 82 instructions at 0x1bd268, no line table
    t_wctomb: wctomb, 9 instructions at 0x1bd3b0, no line table
    t_wcrtomb: wcrtomb, 75 instructions at 0x1bd3d4, no line table
    t_sched_getaffinity: sched_getaffinity, 19 instructions at 0x1bd500, no line table
    t___sched_cpucount: __sched_cpucount, 30 instructions at 0x1bd54c, no line table
    t___block_all_sigs: __block_all_sigs, 8 instructions at 0x1bd5c4, no line table
    t___block_app_sigs: __block_app_sigs, 8 instructions at 0x1bd5e4, no line table
    t___restore_sigs: __restore_sigs, 7 instructions at 0x1bd604, no line table
    t_raise: raise, 30 instructions at 0x1bd620, no line table
    t_fdopen: fdopen (also __fdopen), 118 instructions at 0x1bd698, no line table
    t_dummy__4e8fbb_1: dummy (also __aio_close), 1 instructions at 0x1bd870, no line table
    t___stdio_close: __stdio_close, 11 instructions at 0x1bd874, no line table
    t___stdio_read: __stdio_read, 70 instructions at 0x1bd8a0, no line table
    t___stdio_seek: __stdio_seek, 2 instructions at 0x1bd9b8, no line table
    t___stdio_write: __stdio_write, 100 instructions at 0x1bd9c0, no line table
    t_dummy__4e8fbb_2: dummy (also __unlist_locked_file), 1 instructions at 0x1bdb50, no line table
    t_fclose: fclose, 51 instructions at 0x1bdb54, no line table
    t_fflush: fflush (also fflush_unlocked), 92 instructions at 0x1bdc20, no line table
    t___lockfile: __lockfile, 63 instructions at 0x1bdd90, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_frexp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bbdb0%Z 38%nat TEmpty.
Lemma t_frexp_ok : table_ok Plain.M.loaded_segments t_frexp.
Proof.
  assert (E : t_frexp = build_table Plain.M.loaded_segments 0x1bbdb0%Z 38%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_hypot : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bbe48%Z 82%nat TEmpty.
Lemma t_hypot_ok : table_ok Plain.M.loaded_segments t_hypot.
Proof.
  assert (E : t_hypot = build_table Plain.M.loaded_segments 0x1bbe48%Z 82%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_log : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bbf90%Z 130%nat TEmpty.
Lemma t_log_ok : table_ok Plain.M.loaded_segments t_log.
Proof.
  assert (E : t_log = build_table Plain.M.loaded_segments 0x1bbf90%Z 130%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___math_divzero : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc198%Z 13%nat TEmpty.
Lemma t___math_divzero_ok : table_ok Plain.M.loaded_segments t___math_divzero.
Proof.
  assert (E : t___math_divzero = build_table Plain.M.loaded_segments 0x1bc198%Z 13%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___math_invalid : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc1cc%Z 3%nat TEmpty.
Lemma t___math_invalid_ok : table_ok Plain.M.loaded_segments t___math_invalid.
Proof.
  assert (E : t___math_invalid = build_table Plain.M.loaded_segments 0x1bc1cc%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pow : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc3a8%Z 309%nat TEmpty.
Lemma t_pow_ok : table_ok Plain.M.loaded_segments t_pow.
Proof.
  assert (E : t_pow = build_table Plain.M.loaded_segments 0x1bc3a8%Z 309%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_checkint : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc87c%Z 22%nat TEmpty.
Lemma t_checkint_ok : table_ok Plain.M.loaded_segments t_checkint.
Proof.
  assert (E : t_checkint = build_table Plain.M.loaded_segments 0x1bc87c%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_specialcase__440699 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc8d4%Z 64%nat TEmpty.
Lemma t_specialcase__440699_ok : table_ok Plain.M.loaded_segments t_specialcase__440699.
Proof.
  assert (E : t_specialcase__440699 = build_table Plain.M.loaded_segments 0x1bc8d4%Z 64%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fabs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc9d4%Z 2%nat TEmpty.
Lemma t_fabs_ok : table_ok Plain.M.loaded_segments t_fabs.
Proof.
  assert (E : t_fabs = build_table Plain.M.loaded_segments 0x1bc9d4%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sqrt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc9dc%Z 2%nat TEmpty.
Lemma t_sqrt_ok : table_ok Plain.M.loaded_segments t_sqrt.
Proof.
  assert (E : t_sqrt = build_table Plain.M.loaded_segments 0x1bc9dc%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_scalbn : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bc9e4%Z 38%nat TEmpty.
Lemma t_scalbn_ok : table_ok Plain.M.loaded_segments t_scalbn.
Proof.
  assert (E : t_scalbn = build_table Plain.M.loaded_segments 0x1bc9e4%Z 38%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sin : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bca7c%Z 71%nat TEmpty.
Lemma t_sin_ok : table_ok Plain.M.loaded_segments t_sin.
Proof.
  assert (E : t_sin = build_table Plain.M.loaded_segments 0x1bca7c%Z 71%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sinh : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bcb98%Z 54%nat TEmpty.
Lemma t_sinh_ok : table_ok Plain.M.loaded_segments t_sinh.
Proof.
  assert (E : t_sinh = build_table Plain.M.loaded_segments 0x1bcb98%Z 54%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_tan : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bcc70%Z 57%nat TEmpty.
Lemma t_tan_ok : table_ok Plain.M.loaded_segments t_tan.
Proof.
  assert (E : t_tan = build_table Plain.M.loaded_segments 0x1bcc70%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___tan : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bcd54%Z 108%nat TEmpty.
Lemma t___tan_ok : table_ok Plain.M.loaded_segments t___tan.
Proof.
  assert (E : t___tan = build_table Plain.M.loaded_segments 0x1bcd54%Z 108%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_tanh : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bcf04%Z 69%nat TEmpty.
Lemma t_tanh_ok : table_ok Plain.M.loaded_segments t_tanh.
Proof.
  assert (E : t_tanh = build_table Plain.M.loaded_segments 0x1bcf04%Z 69%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_mmap : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd018%Z 59%nat TEmpty.
Lemma t_mmap_ok : table_ok Plain.M.loaded_segments t_mmap.
Proof.
  assert (E : t_mmap = build_table Plain.M.loaded_segments 0x1bd018%Z 59%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_mprotect : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd104%Z 18%nat TEmpty.
Lemma t_mprotect_ok : table_ok Plain.M.loaded_segments t_mprotect.
Proof.
  assert (E : t_mprotect = build_table Plain.M.loaded_segments 0x1bd104%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_mremap : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd14c%Z 53%nat TEmpty.
Lemma t_mremap_ok : table_ok Plain.M.loaded_segments t_mremap.
Proof.
  assert (E : t_mremap = build_table Plain.M.loaded_segments 0x1bd14c%Z 53%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_munmap : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd220%Z 18%nat TEmpty.
Lemma t_munmap_ok : table_ok Plain.M.loaded_segments t_munmap.
Proof.
  assert (E : t_munmap = build_table Plain.M.loaded_segments 0x1bd220%Z 18%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_mbrtowc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd268%Z 82%nat TEmpty.
Lemma t_mbrtowc_ok : table_ok Plain.M.loaded_segments t_mbrtowc.
Proof.
  assert (E : t_mbrtowc = build_table Plain.M.loaded_segments 0x1bd268%Z 82%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_wctomb : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd3b0%Z 9%nat TEmpty.
Lemma t_wctomb_ok : table_ok Plain.M.loaded_segments t_wctomb.
Proof.
  assert (E : t_wctomb = build_table Plain.M.loaded_segments 0x1bd3b0%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_wcrtomb : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd3d4%Z 75%nat TEmpty.
Lemma t_wcrtomb_ok : table_ok Plain.M.loaded_segments t_wcrtomb.
Proof.
  assert (E : t_wcrtomb = build_table Plain.M.loaded_segments 0x1bd3d4%Z 75%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sched_getaffinity : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd500%Z 19%nat TEmpty.
Lemma t_sched_getaffinity_ok : table_ok Plain.M.loaded_segments t_sched_getaffinity.
Proof.
  assert (E : t_sched_getaffinity = build_table Plain.M.loaded_segments 0x1bd500%Z 19%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___sched_cpucount : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd54c%Z 30%nat TEmpty.
Lemma t___sched_cpucount_ok : table_ok Plain.M.loaded_segments t___sched_cpucount.
Proof.
  assert (E : t___sched_cpucount = build_table Plain.M.loaded_segments 0x1bd54c%Z 30%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___block_all_sigs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd5c4%Z 8%nat TEmpty.
Lemma t___block_all_sigs_ok : table_ok Plain.M.loaded_segments t___block_all_sigs.
Proof.
  assert (E : t___block_all_sigs = build_table Plain.M.loaded_segments 0x1bd5c4%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___block_app_sigs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd5e4%Z 8%nat TEmpty.
Lemma t___block_app_sigs_ok : table_ok Plain.M.loaded_segments t___block_app_sigs.
Proof.
  assert (E : t___block_app_sigs = build_table Plain.M.loaded_segments 0x1bd5e4%Z 8%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___restore_sigs : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd604%Z 7%nat TEmpty.
Lemma t___restore_sigs_ok : table_ok Plain.M.loaded_segments t___restore_sigs.
Proof.
  assert (E : t___restore_sigs = build_table Plain.M.loaded_segments 0x1bd604%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_raise : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd620%Z 30%nat TEmpty.
Lemma t_raise_ok : table_ok Plain.M.loaded_segments t_raise.
Proof.
  assert (E : t_raise = build_table Plain.M.loaded_segments 0x1bd620%Z 30%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fdopen : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd698%Z 118%nat TEmpty.
Lemma t_fdopen_ok : table_ok Plain.M.loaded_segments t_fdopen.
Proof.
  assert (E : t_fdopen = build_table Plain.M.loaded_segments 0x1bd698%Z 118%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_dummy__4e8fbb_1 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd870%Z 1%nat TEmpty.
Lemma t_dummy__4e8fbb_1_ok : table_ok Plain.M.loaded_segments t_dummy__4e8fbb_1.
Proof.
  assert (E : t_dummy__4e8fbb_1 = build_table Plain.M.loaded_segments 0x1bd870%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stdio_close : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd874%Z 11%nat TEmpty.
Lemma t___stdio_close_ok : table_ok Plain.M.loaded_segments t___stdio_close.
Proof.
  assert (E : t___stdio_close = build_table Plain.M.loaded_segments 0x1bd874%Z 11%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stdio_read : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd8a0%Z 70%nat TEmpty.
Lemma t___stdio_read_ok : table_ok Plain.M.loaded_segments t___stdio_read.
Proof.
  assert (E : t___stdio_read = build_table Plain.M.loaded_segments 0x1bd8a0%Z 70%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stdio_seek : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd9b8%Z 2%nat TEmpty.
Lemma t___stdio_seek_ok : table_ok Plain.M.loaded_segments t___stdio_seek.
Proof.
  assert (E : t___stdio_seek = build_table Plain.M.loaded_segments 0x1bd9b8%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___stdio_write : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bd9c0%Z 100%nat TEmpty.
Lemma t___stdio_write_ok : table_ok Plain.M.loaded_segments t___stdio_write.
Proof.
  assert (E : t___stdio_write = build_table Plain.M.loaded_segments 0x1bd9c0%Z 100%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_dummy__4e8fbb_2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdb50%Z 1%nat TEmpty.
Lemma t_dummy__4e8fbb_2_ok : table_ok Plain.M.loaded_segments t_dummy__4e8fbb_2.
Proof.
  assert (E : t_dummy__4e8fbb_2 = build_table Plain.M.loaded_segments 0x1bdb50%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fclose : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdb54%Z 51%nat TEmpty.
Lemma t_fclose_ok : table_ok Plain.M.loaded_segments t_fclose.
Proof.
  assert (E : t_fclose = build_table Plain.M.loaded_segments 0x1bdb54%Z 51%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fflush : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdc20%Z 92%nat TEmpty.
Lemma t_fflush_ok : table_ok Plain.M.loaded_segments t_fflush.
Proof.
  assert (E : t_fflush = build_table Plain.M.loaded_segments 0x1bdc20%Z 92%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___lockfile : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1bdd90%Z 63%nat TEmpty.
Lemma t___lockfile_ok : table_ok Plain.M.loaded_segments t___lockfile.
Proof.
  assert (E : t___lockfile = build_table Plain.M.loaded_segments 0x1bdd90%Z 63%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
