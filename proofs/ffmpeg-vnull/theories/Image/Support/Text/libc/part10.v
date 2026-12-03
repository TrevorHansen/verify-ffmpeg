(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 35 functions, 2010 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t___timedwait: __timedwait, 45 instructions at 0x1c8558, no line table
    t_pthread_cond_wait: pthread_cond_wait, 2 instructions at 0x1c860c, no line table
    t_dummy_0: dummy_0 (also __acquire_ptc, __release_ptc, __membarrier_init, __dl_thread_cleanup, __pthread_tsd_run_dtors, __do_orphaned_stdio_locks), 1 instructions at 0x1c8614, no line table
    t___tl_unlock: __tl_unlock, 28 instructions at 0x1c8618, no line table
    t___tl_sync: __tl_sync, 34 instructions at 0x1c8688, no line table
    t_pthread_exit: pthread_exit (also __pthread_exit), 185 instructions at 0x1c8710, no line table
    t_pthread_create: pthread_create (also __pthread_create), 425 instructions at 0x1c8a18, no line table
    t_start_c11: start_c11, 6 instructions at 0x1c90bc, no line table
    t_start: start, 40 instructions at 0x1c90d4, no line table
    t_pthread_join: pthread_join (also __pthread_join), 2 instructions at 0x1c9174, no line table
    t_pthread_timedjoin_np: pthread_timedjoin_np (also __pthread_timedjoin_np), 82 instructions at 0x1c917c, no line table
    t_pthread_mutex_destroy: pthread_mutex_destroy, 10 instructions at 0x1c92c4, no line table
    t_pthread_mutex_init: pthread_mutex_init, 32 instructions at 0x1c92ec, no line table
    t_pthread_mutex_lock: pthread_mutex_lock (also __pthread_mutex_lock), 15 instructions at 0x1c936c, no line table
    t_pthread_mutex_timedlock: pthread_mutex_timedlock (also __pthread_mutex_timedlock), 182 instructions at 0x1c93a8, no line table
    t___pthread_mutex_trylock_owner: __pthread_mutex_trylock_owner, 106 instructions at 0x1c9680, no line table
    t_pthread_mutex_trylock: pthread_mutex_trylock (also __pthread_mutex_trylock), 12 instructions at 0x1c9828, no line table
    t_pthread_mutex_unlock: pthread_mutex_unlock (also __pthread_mutex_unlock), 122 instructions at 0x1c9858, no line table
    t_pthread_setcancelstate: pthread_setcancelstate (also __pthread_setcancelstate), 11 instructions at 0x1c9c88, no line table
    t_pthread_testcancel: pthread_testcancel (also __pthread_testcancel), 1 instructions at 0x1c9cb4, no line table
    t_dummy__4e8fbb_4: dummy (also __testcancel), 1 instructions at 0x1c9cb8, no line table
    t___set_thread_area: __set_thread_area, 3 instructions at 0x1c9cbc, no line table
    t___unmapself: __unmapself, 4 instructions at 0x1c9cc8, no line table
    t___clone: __clone, 17 instructions at 0x1c9cd8, no line table
    t___vm_wait: __vm_wait, 20 instructions at 0x1c9d1c, no line table
    t___vm_lock: __vm_lock, 11 instructions at 0x1c9d6c, no line table
    t___vm_unlock: __vm_unlock, 29 instructions at 0x1c9d98, no line table
    t_clock: clock, 44 instructions at 0x1c9e0c, no line table
    t_clock_gettime: clock_gettime (also __clock_gettime), 46 instructions at 0x1c9ebc, no line table
    t_cgt_init: cgt_init, 34 instructions at 0x1c9f74, no line table
    t___vdsosym: __vdsosym, 189 instructions at 0x1c9ffc, no line table
    t_count_syms_gnu: count_syms_gnu, 34 instructions at 0x1ca2f0, no line table
    t_gettimeofday: gettimeofday, 33 instructions at 0x1ca378, no line table
    t_gmtime_r: gmtime_r (also __gmtime_r), 22 instructions at 0x1ca3fc, no line table
    t___secs_to_tm: __secs_to_tm, 182 instructions at 0x1ca454, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t___timedwait : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8558%Z 45%nat TEmpty.
Lemma t___timedwait_ok : table_ok Plain.M.loaded_segments t___timedwait.
Proof.
  assert (E : t___timedwait = build_table Plain.M.loaded_segments 0x1c8558%Z 45%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_cond_wait : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c860c%Z 2%nat TEmpty.
Lemma t_pthread_cond_wait_ok : table_ok Plain.M.loaded_segments t_pthread_cond_wait.
Proof.
  assert (E : t_pthread_cond_wait = build_table Plain.M.loaded_segments 0x1c860c%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_dummy_0 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8614%Z 1%nat TEmpty.
Lemma t_dummy_0_ok : table_ok Plain.M.loaded_segments t_dummy_0.
Proof.
  assert (E : t_dummy_0 = build_table Plain.M.loaded_segments 0x1c8614%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___tl_unlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8618%Z 28%nat TEmpty.
Lemma t___tl_unlock_ok : table_ok Plain.M.loaded_segments t___tl_unlock.
Proof.
  assert (E : t___tl_unlock = build_table Plain.M.loaded_segments 0x1c8618%Z 28%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___tl_sync : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8688%Z 34%nat TEmpty.
Lemma t___tl_sync_ok : table_ok Plain.M.loaded_segments t___tl_sync.
Proof.
  assert (E : t___tl_sync = build_table Plain.M.loaded_segments 0x1c8688%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_exit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8710%Z 185%nat TEmpty.
Lemma t_pthread_exit_ok : table_ok Plain.M.loaded_segments t_pthread_exit.
Proof.
  assert (E : t_pthread_exit = build_table Plain.M.loaded_segments 0x1c8710%Z 185%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_create : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c8a18%Z 425%nat TEmpty.
Lemma t_pthread_create_ok : table_ok Plain.M.loaded_segments t_pthread_create.
Proof.
  assert (E : t_pthread_create = build_table Plain.M.loaded_segments 0x1c8a18%Z 425%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_start_c11 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c90bc%Z 6%nat TEmpty.
Lemma t_start_c11_ok : table_ok Plain.M.loaded_segments t_start_c11.
Proof.
  assert (E : t_start_c11 = build_table Plain.M.loaded_segments 0x1c90bc%Z 6%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_start : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c90d4%Z 40%nat TEmpty.
Lemma t_start_ok : table_ok Plain.M.loaded_segments t_start.
Proof.
  assert (E : t_start = build_table Plain.M.loaded_segments 0x1c90d4%Z 40%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_join : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9174%Z 2%nat TEmpty.
Lemma t_pthread_join_ok : table_ok Plain.M.loaded_segments t_pthread_join.
Proof.
  assert (E : t_pthread_join = build_table Plain.M.loaded_segments 0x1c9174%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_timedjoin_np : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c917c%Z 82%nat TEmpty.
Lemma t_pthread_timedjoin_np_ok : table_ok Plain.M.loaded_segments t_pthread_timedjoin_np.
Proof.
  assert (E : t_pthread_timedjoin_np = build_table Plain.M.loaded_segments 0x1c917c%Z 82%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_mutex_destroy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c92c4%Z 10%nat TEmpty.
Lemma t_pthread_mutex_destroy_ok : table_ok Plain.M.loaded_segments t_pthread_mutex_destroy.
Proof.
  assert (E : t_pthread_mutex_destroy = build_table Plain.M.loaded_segments 0x1c92c4%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_mutex_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c92ec%Z 32%nat TEmpty.
Lemma t_pthread_mutex_init_ok : table_ok Plain.M.loaded_segments t_pthread_mutex_init.
Proof.
  assert (E : t_pthread_mutex_init = build_table Plain.M.loaded_segments 0x1c92ec%Z 32%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_mutex_lock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c936c%Z 15%nat TEmpty.
Lemma t_pthread_mutex_lock_ok : table_ok Plain.M.loaded_segments t_pthread_mutex_lock.
Proof.
  assert (E : t_pthread_mutex_lock = build_table Plain.M.loaded_segments 0x1c936c%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_mutex_timedlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c93a8%Z 182%nat TEmpty.
Lemma t_pthread_mutex_timedlock_ok : table_ok Plain.M.loaded_segments t_pthread_mutex_timedlock.
Proof.
  assert (E : t_pthread_mutex_timedlock = build_table Plain.M.loaded_segments 0x1c93a8%Z 182%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___pthread_mutex_trylock_owner : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9680%Z 106%nat TEmpty.
Lemma t___pthread_mutex_trylock_owner_ok : table_ok Plain.M.loaded_segments t___pthread_mutex_trylock_owner.
Proof.
  assert (E : t___pthread_mutex_trylock_owner = build_table Plain.M.loaded_segments 0x1c9680%Z 106%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_mutex_trylock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9828%Z 12%nat TEmpty.
Lemma t_pthread_mutex_trylock_ok : table_ok Plain.M.loaded_segments t_pthread_mutex_trylock.
Proof.
  assert (E : t_pthread_mutex_trylock = build_table Plain.M.loaded_segments 0x1c9828%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_mutex_unlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9858%Z 122%nat TEmpty.
Lemma t_pthread_mutex_unlock_ok : table_ok Plain.M.loaded_segments t_pthread_mutex_unlock.
Proof.
  assert (E : t_pthread_mutex_unlock = build_table Plain.M.loaded_segments 0x1c9858%Z 122%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_setcancelstate : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9c88%Z 11%nat TEmpty.
Lemma t_pthread_setcancelstate_ok : table_ok Plain.M.loaded_segments t_pthread_setcancelstate.
Proof.
  assert (E : t_pthread_setcancelstate = build_table Plain.M.loaded_segments 0x1c9c88%Z 11%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pthread_testcancel : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9cb4%Z 1%nat TEmpty.
Lemma t_pthread_testcancel_ok : table_ok Plain.M.loaded_segments t_pthread_testcancel.
Proof.
  assert (E : t_pthread_testcancel = build_table Plain.M.loaded_segments 0x1c9cb4%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_dummy__4e8fbb_4 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9cb8%Z 1%nat TEmpty.
Lemma t_dummy__4e8fbb_4_ok : table_ok Plain.M.loaded_segments t_dummy__4e8fbb_4.
Proof.
  assert (E : t_dummy__4e8fbb_4 = build_table Plain.M.loaded_segments 0x1c9cb8%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___set_thread_area : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9cbc%Z 3%nat TEmpty.
Lemma t___set_thread_area_ok : table_ok Plain.M.loaded_segments t___set_thread_area.
Proof.
  assert (E : t___set_thread_area = build_table Plain.M.loaded_segments 0x1c9cbc%Z 3%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___unmapself : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9cc8%Z 4%nat TEmpty.
Lemma t___unmapself_ok : table_ok Plain.M.loaded_segments t___unmapself.
Proof.
  assert (E : t___unmapself = build_table Plain.M.loaded_segments 0x1c9cc8%Z 4%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___clone : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9cd8%Z 17%nat TEmpty.
Lemma t___clone_ok : table_ok Plain.M.loaded_segments t___clone.
Proof.
  assert (E : t___clone = build_table Plain.M.loaded_segments 0x1c9cd8%Z 17%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___vm_wait : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9d1c%Z 20%nat TEmpty.
Lemma t___vm_wait_ok : table_ok Plain.M.loaded_segments t___vm_wait.
Proof.
  assert (E : t___vm_wait = build_table Plain.M.loaded_segments 0x1c9d1c%Z 20%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___vm_lock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9d6c%Z 11%nat TEmpty.
Lemma t___vm_lock_ok : table_ok Plain.M.loaded_segments t___vm_lock.
Proof.
  assert (E : t___vm_lock = build_table Plain.M.loaded_segments 0x1c9d6c%Z 11%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___vm_unlock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9d98%Z 29%nat TEmpty.
Lemma t___vm_unlock_ok : table_ok Plain.M.loaded_segments t___vm_unlock.
Proof.
  assert (E : t___vm_unlock = build_table Plain.M.loaded_segments 0x1c9d98%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_clock : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9e0c%Z 44%nat TEmpty.
Lemma t_clock_ok : table_ok Plain.M.loaded_segments t_clock.
Proof.
  assert (E : t_clock = build_table Plain.M.loaded_segments 0x1c9e0c%Z 44%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_clock_gettime : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9ebc%Z 46%nat TEmpty.
Lemma t_clock_gettime_ok : table_ok Plain.M.loaded_segments t_clock_gettime.
Proof.
  assert (E : t_clock_gettime = build_table Plain.M.loaded_segments 0x1c9ebc%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_cgt_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9f74%Z 34%nat TEmpty.
Lemma t_cgt_init_ok : table_ok Plain.M.loaded_segments t_cgt_init.
Proof.
  assert (E : t_cgt_init = build_table Plain.M.loaded_segments 0x1c9f74%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___vdsosym : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1c9ffc%Z 189%nat TEmpty.
Lemma t___vdsosym_ok : table_ok Plain.M.loaded_segments t___vdsosym.
Proof.
  assert (E : t___vdsosym = build_table Plain.M.loaded_segments 0x1c9ffc%Z 189%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_count_syms_gnu : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ca2f0%Z 34%nat TEmpty.
Lemma t_count_syms_gnu_ok : table_ok Plain.M.loaded_segments t_count_syms_gnu.
Proof.
  assert (E : t_count_syms_gnu = build_table Plain.M.loaded_segments 0x1ca2f0%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_gettimeofday : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ca378%Z 33%nat TEmpty.
Lemma t_gettimeofday_ok : table_ok Plain.M.loaded_segments t_gettimeofday.
Proof.
  assert (E : t_gettimeofday = build_table Plain.M.loaded_segments 0x1ca378%Z 33%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_gmtime_r : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ca3fc%Z 22%nat TEmpty.
Lemma t_gmtime_r_ok : table_ok Plain.M.loaded_segments t_gmtime_r.
Proof.
  assert (E : t_gmtime_r = build_table Plain.M.loaded_segments 0x1ca3fc%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___secs_to_tm : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1ca454%Z 182%nat TEmpty.
Lemma t___secs_to_tm_ok : table_ok Plain.M.loaded_segments t___secs_to_tm.
Proof.
  assert (E : t___secs_to_tm = build_table Plain.M.loaded_segments 0x1ca454%Z 182%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
