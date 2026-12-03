(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 28 functions, 2008 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_memmove: memmove, 95 instructions at 0x1c65f8, no line table
    t_memset: memset, 62 instructions at 0x1c6774, no line table
    t_strchr: strchr, 15 instructions at 0x1c686c, no line table
    t_strchrnul: strchrnul (also __strchrnul), 56 instructions at 0x1c68a8, no line table
    t_strcmp: strcmp, 14 instructions at 0x1c6988, no line table
    t_strcpy: strcpy, 10 instructions at 0x1c69c0, no line table
    t_stpcpy: stpcpy (also __stpcpy), 48 instructions at 0x1c69e8, no line table
    t_strcspn: strcspn, 70 instructions at 0x1c6aa8, no line table
    t_strerror_r: strerror_r (also __xpg_strerror_r), 38 instructions at 0x1c6bc0, no line table
    t_strlen: strlen, 36 instructions at 0x1c6c58, no line table
    t_strncmp: strncmp, 24 instructions at 0x1c6ce8, no line table
    t_strnlen: strnlen, 17 instructions at 0x1c6d48, no line table
    t_strspn: strspn, 62 instructions at 0x1c6d8c, no line table
    t_strstr: strstr, 89 instructions at 0x1c6e84, no line table
    t_fourbyte_strstr: fourbyte_strstr, 35 instructions at 0x1c6fe8, no line table
    t_twoway_strstr: twoway_strstr, 260 instructions at 0x1c7074, no line table
    t___lock: __lock, 162 instructions at 0x1c7484, no line table
    t___unlock: __unlock, 29 instructions at 0x1c770c, no line table
    t_sccp: sccp (also __syscall_cp_c), 9 instructions at 0x1c7780, no line table
    t___syscall_cp: __syscall_cp, 1 instructions at 0x1c77a4, no line table
    t_pthread_cond_broadcast: pthread_cond_broadcast, 29 instructions at 0x1c77a8, no line table
    t_pthread_cond_destroy: pthread_cond_destroy, 58 instructions at 0x1c781c, no line table
    t___wait: __wait, 55 instructions at 0x1c7904, no line table
    t_pthread_cond_init: pthread_cond_init, 40 instructions at 0x1c79e0, no line table
    t_pthread_cond_signal: pthread_cond_signal, 29 instructions at 0x1c7a80, no line table
    t_pthread_cond_timedwait: pthread_cond_timedwait (also __pthread_cond_timedwait), 420 instructions at 0x1c7af4, no line table
    t___private_cond_signal: __private_cond_signal, 147 instructions at 0x1c8184, no line table
    t___timedwait_cp: __timedwait_cp, 98 instructions at 0x1c83d0, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_memmove : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c65f8%Z 95%nat TEmpty.
Lemma t_memmove_ok : table_ok Plain.M.loaded_segments t_memmove.
Proof.
  assert (E : t_memmove = build_table Plain.M.loaded_segments 0x1c65f8%Z 95%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_memset : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6774%Z 62%nat TEmpty.
Lemma t_memset_ok : table_ok Plain.M.loaded_segments t_memset.
Proof.
  assert (E : t_memset = build_table Plain.M.loaded_segments 0x1c6774%Z 62%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strchr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c686c%Z 15%nat TEmpty.
Lemma t_strchr_ok : table_ok Plain.M.loaded_segments t_strchr.
Proof.
  assert (E : t_strchr = build_table Plain.M.loaded_segments 0x1c686c%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strchrnul : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c68a8%Z 56%nat TEmpty.
Lemma t_strchrnul_ok : table_ok Plain.M.loaded_segments t_strchrnul.
Proof.
  assert (E : t_strchrnul = build_table Plain.M.loaded_segments 0x1c68a8%Z 56%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strcmp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6988%Z 14%nat TEmpty.
Lemma t_strcmp_ok : table_ok Plain.M.loaded_segments t_strcmp.
Proof.
  assert (E : t_strcmp = build_table Plain.M.loaded_segments 0x1c6988%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strcpy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c69c0%Z 10%nat TEmpty.
Lemma t_strcpy_ok : table_ok Plain.M.loaded_segments t_strcpy.
Proof.
  assert (E : t_strcpy = build_table Plain.M.loaded_segments 0x1c69c0%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_stpcpy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c69e8%Z 48%nat TEmpty.
Lemma t_stpcpy_ok : table_ok Plain.M.loaded_segments t_stpcpy.
Proof.
  assert (E : t_stpcpy = build_table Plain.M.loaded_segments 0x1c69e8%Z 48%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strcspn : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6aa8%Z 70%nat TEmpty.
Lemma t_strcspn_ok : table_ok Plain.M.loaded_segments t_strcspn.
Proof.
  assert (E : t_strcspn = build_table Plain.M.loaded_segments 0x1c6aa8%Z 70%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strerror_r : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6bc0%Z 38%nat TEmpty.
Lemma t_strerror_r_ok : table_ok Plain.M.loaded_segments t_strerror_r.
Proof.
  assert (E : t_strerror_r = build_table Plain.M.loaded_segments 0x1c6bc0%Z 38%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strlen : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6c58%Z 36%nat TEmpty.
Lemma t_strlen_ok : table_ok Plain.M.loaded_segments t_strlen.
Proof.
  assert (E : t_strlen = build_table Plain.M.loaded_segments 0x1c6c58%Z 36%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strncmp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6ce8%Z 24%nat TEmpty.
Lemma t_strncmp_ok : table_ok Plain.M.loaded_segments t_strncmp.
Proof.
  assert (E : t_strncmp = build_table Plain.M.loaded_segments 0x1c6ce8%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strnlen : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6d48%Z 17%nat TEmpty.
Lemma t_strnlen_ok : table_ok Plain.M.loaded_segments t_strnlen.
Proof.
  assert (E : t_strnlen = build_table Plain.M.loaded_segments 0x1c6d48%Z 17%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strspn : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6d8c%Z 62%nat TEmpty.
Lemma t_strspn_ok : table_ok Plain.M.loaded_segments t_strspn.
Proof.
  assert (E : t_strspn = build_table Plain.M.loaded_segments 0x1c6d8c%Z 62%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_strstr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6e84%Z 89%nat TEmpty.
Lemma t_strstr_ok : table_ok Plain.M.loaded_segments t_strstr.
Proof.
  assert (E : t_strstr = build_table Plain.M.loaded_segments 0x1c6e84%Z 89%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fourbyte_strstr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c6fe8%Z 35%nat TEmpty.
Lemma t_fourbyte_strstr_ok : table_ok Plain.M.loaded_segments t_fourbyte_strstr.
Proof.
  assert (E : t_fourbyte_strstr = build_table Plain.M.loaded_segments 0x1c6fe8%Z 35%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_twoway_strstr : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c7074%Z 260%nat TEmpty.
Lemma t_twoway_strstr_ok : table_ok Plain.M.loaded_segments t_twoway_strstr.
Proof.
  assert (E : t_twoway_strstr = build_table Plain.M.loaded_segments 0x1c7074%Z 260%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___lock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c7484%Z 162%nat TEmpty.
Lemma t___lock_ok : table_ok Plain.M.loaded_segments t___lock.
Proof.
  assert (E : t___lock = build_table Plain.M.loaded_segments 0x1c7484%Z 162%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___unlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c770c%Z 29%nat TEmpty.
Lemma t___unlock_ok : table_ok Plain.M.loaded_segments t___unlock.
Proof.
  assert (E : t___unlock = build_table Plain.M.loaded_segments 0x1c770c%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_sccp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c7780%Z 9%nat TEmpty.
Lemma t_sccp_ok : table_ok Plain.M.loaded_segments t_sccp.
Proof.
  assert (E : t_sccp = build_table Plain.M.loaded_segments 0x1c7780%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___syscall_cp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c77a4%Z 1%nat TEmpty.
Lemma t___syscall_cp_ok : table_ok Plain.M.loaded_segments t___syscall_cp.
Proof.
  assert (E : t___syscall_cp = build_table Plain.M.loaded_segments 0x1c77a4%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_cond_broadcast : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c77a8%Z 29%nat TEmpty.
Lemma t_pthread_cond_broadcast_ok : table_ok Plain.M.loaded_segments t_pthread_cond_broadcast.
Proof.
  assert (E : t_pthread_cond_broadcast = build_table Plain.M.loaded_segments 0x1c77a8%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_cond_destroy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c781c%Z 58%nat TEmpty.
Lemma t_pthread_cond_destroy_ok : table_ok Plain.M.loaded_segments t_pthread_cond_destroy.
Proof.
  assert (E : t_pthread_cond_destroy = build_table Plain.M.loaded_segments 0x1c781c%Z 58%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___wait : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c7904%Z 55%nat TEmpty.
Lemma t___wait_ok : table_ok Plain.M.loaded_segments t___wait.
Proof.
  assert (E : t___wait = build_table Plain.M.loaded_segments 0x1c7904%Z 55%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_cond_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c79e0%Z 40%nat TEmpty.
Lemma t_pthread_cond_init_ok : table_ok Plain.M.loaded_segments t_pthread_cond_init.
Proof.
  assert (E : t_pthread_cond_init = build_table Plain.M.loaded_segments 0x1c79e0%Z 40%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_cond_signal : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c7a80%Z 29%nat TEmpty.
Lemma t_pthread_cond_signal_ok : table_ok Plain.M.loaded_segments t_pthread_cond_signal.
Proof.
  assert (E : t_pthread_cond_signal = build_table Plain.M.loaded_segments 0x1c7a80%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_cond_timedwait : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c7af4%Z 420%nat TEmpty.
Lemma t_pthread_cond_timedwait_ok : table_ok Plain.M.loaded_segments t_pthread_cond_timedwait.
Proof.
  assert (E : t_pthread_cond_timedwait = build_table Plain.M.loaded_segments 0x1c7af4%Z 420%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___private_cond_signal : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8184%Z 147%nat TEmpty.
Lemma t___private_cond_signal_ok : table_ok Plain.M.loaded_segments t___private_cond_signal.
Proof.
  assert (E : t___private_cond_signal = build_table Plain.M.loaded_segments 0x1c8184%Z 147%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___timedwait_cp : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c83d0%Z 98%nat TEmpty.
Lemma t___timedwait_cp_ok : table_ok Plain.M.loaded_segments t___timedwait_cp.
Proof.
  assert (E : t___timedwait_cp = build_table Plain.M.loaded_segments 0x1c83d0%Z 98%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
