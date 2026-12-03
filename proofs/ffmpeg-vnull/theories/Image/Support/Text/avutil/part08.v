(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 1 functions, 4131 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_sha256_transform: sha256_transform, 4131 instructions at 0x8dfa8, libavutil/sha.c:204-271,libavutil/bswap.h:64-64
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_sha256_transform : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x8dfa8%Z 4131%nat TEmpty.
Lemma t_sha256_transform_ok : table_ok Plain.M.loaded_segments t_sha256_transform.
Proof.
  assert (E : t_sha256_transform = build_table Plain.M.loaded_segments 0x8dfa8%Z 4131%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
