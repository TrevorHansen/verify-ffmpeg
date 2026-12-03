(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 3 functions, 2504 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_channel_layout_compare: av_channel_layout_compare, 57 instructions at 0x84284, libavutil/channel_layout.c:814-841
    t_av_channel_layout_retype: av_channel_layout_retype, 344 instructions at 0x84368, libavutil/channel_layout.c:239-981
    t_av_sscanf: av_sscanf, 2103 instructions at 0x848c8, libavutil/avsscanf.c:86-968,libavutil/avstring.h:204-220
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_channel_layout_compare : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x84284%Z 57%nat TEmpty.
Lemma t_av_channel_layout_compare_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_compare.
Proof.
  assert (E : t_av_channel_layout_compare = build_table Plain.M.loaded_segments 0x84284%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_channel_layout_retype : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x84368%Z 344%nat TEmpty.
Lemma t_av_channel_layout_retype_ok : table_ok Plain.M.loaded_segments t_av_channel_layout_retype.
Proof.
  assert (E : t_av_channel_layout_retype = build_table Plain.M.loaded_segments 0x84368%Z 344%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_sscanf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x848c8%Z 2103%nat TEmpty.
Lemma t_av_sscanf_ok : table_ok Plain.M.loaded_segments t_av_sscanf.
Proof.
  assert (E : t_av_sscanf = build_table Plain.M.loaded_segments 0x848c8%Z 2103%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
