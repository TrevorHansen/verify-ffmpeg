(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 12 functions, 2121 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_get_meta: get_meta, 68 instructions at 0x1b7ca0, no line table
    t_nontrivial_free: nontrivial_free, 246 instructions at 0x1b7db0, no line table
    t___malloc_alloc_meta: __malloc_alloc_meta, 182 instructions at 0x1b8188, no line table
    t___libc_malloc_impl: __libc_malloc_impl, 220 instructions at 0x1b8460, no line table
    t_alloc_slot: alloc_slot, 553 instructions at 0x1b87d0, no line table
    t_enframe: enframe, 84 instructions at 0x1b9074, no line table
    t___malloc_allzerop: __malloc_allzerop, 94 instructions at 0x1b91c4, no line table
    t_posix_memalign: posix_memalign, 25 instructions at 0x1b933c, no line table
    t_aligned_alloc: aligned_alloc, 184 instructions at 0x1b93a0, no line table
    t_realloc: realloc, 1 instructions at 0x1b9680, no line table
    t___libc_realloc: __libc_realloc, 272 instructions at 0x1b9684, no line table
    t_acos: acos, 192 instructions at 0x1b9b08, no line table
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_get_meta : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7ca0%Z 68%nat TEmpty.
Lemma t_get_meta_ok : table_ok Plain.M.loaded_segments t_get_meta.
Proof.
  assert (E : t_get_meta = build_table Plain.M.loaded_segments 0x1b7ca0%Z 68%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_nontrivial_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b7db0%Z 246%nat TEmpty.
Lemma t_nontrivial_free_ok : table_ok Plain.M.loaded_segments t_nontrivial_free.
Proof.
  assert (E : t_nontrivial_free = build_table Plain.M.loaded_segments 0x1b7db0%Z 246%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___malloc_alloc_meta : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b8188%Z 182%nat TEmpty.
Lemma t___malloc_alloc_meta_ok : table_ok Plain.M.loaded_segments t___malloc_alloc_meta.
Proof.
  assert (E : t___malloc_alloc_meta = build_table Plain.M.loaded_segments 0x1b8188%Z 182%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___libc_malloc_impl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b8460%Z 220%nat TEmpty.
Lemma t___libc_malloc_impl_ok : table_ok Plain.M.loaded_segments t___libc_malloc_impl.
Proof.
  assert (E : t___libc_malloc_impl = build_table Plain.M.loaded_segments 0x1b8460%Z 220%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_alloc_slot : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b87d0%Z 553%nat TEmpty.
Lemma t_alloc_slot_ok : table_ok Plain.M.loaded_segments t_alloc_slot.
Proof.
  assert (E : t_alloc_slot = build_table Plain.M.loaded_segments 0x1b87d0%Z 553%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_enframe : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b9074%Z 84%nat TEmpty.
Lemma t_enframe_ok : table_ok Plain.M.loaded_segments t_enframe.
Proof.
  assert (E : t_enframe = build_table Plain.M.loaded_segments 0x1b9074%Z 84%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___malloc_allzerop : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b91c4%Z 94%nat TEmpty.
Lemma t___malloc_allzerop_ok : table_ok Plain.M.loaded_segments t___malloc_allzerop.
Proof.
  assert (E : t___malloc_allzerop = build_table Plain.M.loaded_segments 0x1b91c4%Z 94%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_posix_memalign : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b933c%Z 25%nat TEmpty.
Lemma t_posix_memalign_ok : table_ok Plain.M.loaded_segments t_posix_memalign.
Proof.
  assert (E : t_posix_memalign = build_table Plain.M.loaded_segments 0x1b933c%Z 25%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_aligned_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b93a0%Z 184%nat TEmpty.
Lemma t_aligned_alloc_ok : table_ok Plain.M.loaded_segments t_aligned_alloc.
Proof.
  assert (E : t_aligned_alloc = build_table Plain.M.loaded_segments 0x1b93a0%Z 184%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_realloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b9680%Z 1%nat TEmpty.
Lemma t_realloc_ok : table_ok Plain.M.loaded_segments t_realloc.
Proof.
  assert (E : t_realloc = build_table Plain.M.loaded_segments 0x1b9680%Z 1%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t___libc_realloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b9684%Z 272%nat TEmpty.
Lemma t___libc_realloc_ok : table_ok Plain.M.loaded_segments t___libc_realloc.
Proof.
  assert (E : t___libc_realloc = build_table Plain.M.loaded_segments 0x1b9684%Z 272%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_acos : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x1b9b08%Z 192%nat TEmpty.
Lemma t_acos_ok : table_ok Plain.M.loaded_segments t_acos.
Proof.
  assert (E : t_acos = build_table Plain.M.loaded_segments 0x1b9b08%Z 192%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
