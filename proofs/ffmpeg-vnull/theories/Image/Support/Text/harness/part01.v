(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 5 functions, 1424 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_LLVMFuzzerTestOneInput: LLVMFuzzerTestOneInput, 1209 instructions at 0x7c2a0, build/lib/plain/ffmpeg-ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer/src/tools/target_dec_fuzzer.c:181-668,bui
    t_audio_video_handler: audio_video_handler, 27 instructions at 0x7d584, build/lib/plain/ffmpeg-ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer/src/tools/target_dec_fuzzer.c:96-100
    t_subtitle_handler: subtitle_handler, 34 instructions at 0x7d5f0, build/lib/plain/ffmpeg-ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer/src/tools/target_dec_fuzzer.c:85-91
    t_error: error, 12 instructions at 0x7d678, build/lib/plain/ffmpeg-ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer/src/tools/target_dec_fuzzer.c:64-66
    t_fuzz_get_buffer2: fuzz_get_buffer2, 142 instructions at 0x7d6a8, build/lib/plain/ffmpeg-ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer/src/tools/target_dec_fuzzer.c:116-175
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_LLVMFuzzerTestOneInput : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7c2a0%Z 1209%nat TEmpty.
Lemma t_LLVMFuzzerTestOneInput_ok : table_ok Plain.M.loaded_segments t_LLVMFuzzerTestOneInput.
Proof.
  assert (E : t_LLVMFuzzerTestOneInput = build_table Plain.M.loaded_segments 0x7c2a0%Z 1209%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_audio_video_handler : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d584%Z 27%nat TEmpty.
Lemma t_audio_video_handler_ok : table_ok Plain.M.loaded_segments t_audio_video_handler.
Proof.
  assert (E : t_audio_video_handler = build_table Plain.M.loaded_segments 0x7d584%Z 27%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_subtitle_handler : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d5f0%Z 34%nat TEmpty.
Lemma t_subtitle_handler_ok : table_ok Plain.M.loaded_segments t_subtitle_handler.
Proof.
  assert (E : t_subtitle_handler = build_table Plain.M.loaded_segments 0x7d5f0%Z 34%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_error : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d678%Z 12%nat TEmpty.
Lemma t_error_ok : table_ok Plain.M.loaded_segments t_error.
Proof.
  assert (E : t_error = build_table Plain.M.loaded_segments 0x7d678%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_fuzz_get_buffer2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x7d6a8%Z 142%nat TEmpty.
Lemma t_fuzz_get_buffer2_ok : table_ok Plain.M.loaded_segments t_fuzz_get_buffer2.
Proof.
  assert (E : t_fuzz_get_buffer2 = build_table Plain.M.loaded_segments 0x7d6a8%Z 142%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
