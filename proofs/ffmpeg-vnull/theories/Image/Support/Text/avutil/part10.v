(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 22 functions, 1998 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_image_check_sar: av_image_check_sar, 32 instructions at 0x94db0, libavutil/imgutils.c:324-342
    t_image_copy_plane: image_copy_plane, 66 instructions at 0x94e30, libavutil/imgutils.c:347-357
    t_av_image_copy: av_image_copy, 22 instructions at 0x94f38, libavutil/imgutils.c:425-436
    t_image_copy: image_copy, 140 instructions at 0x94f90, libavutil/imgutils.c:386-420
    t_av_frame_alloc: av_frame_alloc, 36 instructions at 0x95340, libavutil/frame.c:33-62
    t_av_frame_free: av_frame_free, 15 instructions at 0x953d0, libavutil/frame.c:66-71
    t_av_frame_unref: av_frame_unref, 76 instructions at 0x9540c, libavutil/frame.c:33-521
    t_av_frame_get_buffer: av_frame_get_buffer, 254 instructions at 0x957a8, libavutil/frame.c:77-218
    t_av_frame_ref: av_frame_ref, 147 instructions at 0x95a0c, libavutil/frame.c:279-374
    t_frame_copy_props: frame_copy_props, 149 instructions at 0x95c58, libavutil/frame.c:221-654
    t_av_frame_copy: av_frame_copy, 118 instructions at 0x95eac, libavutil/frame.c:672-723,libavutil/imgutils.h:188-188
    t_av_frame_replace: av_frame_replace, 224 instructions at 0x96084, libavutil/frame.c:377-481
    t_av_frame_move_ref: av_frame_move_ref, 42 instructions at 0x96404, libavutil/frame.c:33-533
    t_av_frame_new_side_data: av_frame_new_side_data, 24 instructions at 0x964ac, libavutil/frame.c:643-656
    t_av_frame_get_side_data: av_frame_get_side_data, 7 instructions at 0x9650c, libavutil/frame.c:663-663,libavutil/frame.h:1207-1207
    t_av_frame_remove_side_data: av_frame_remove_side_data, 7 instructions at 0x96528, libavutil/frame.c:727-727
    t_av_frame_apply_cropping: av_frame_apply_cropping, 223 instructions at 0x96544, libavutil/frame.c:733-827,libavutil/intmath.h:120-120
    t_calc_cropping_offsets: calc_cropping_offsets, 73 instructions at 0x968d0, libavutil/frame.c:733-758
    t_av_frame_side_data_remove: av_frame_side_data_remove, 50 instructions at 0x969f4, libavutil/side_data.c:87-122
    t_av_frame_side_data_free: av_frame_side_data_free, 38 instructions at 0x96abc, libavutil/side_data.c:85-146
    t_ff_frame_side_data_add_from_buf: ff_frame_side_data_add_from_buf, 52 instructions at 0x96b54, libavutil/side_data.c:158-189
    t_av_frame_side_data_clone: av_frame_side_data_clone, 203 instructions at 0x96c24, libavutil/side_data.c:72-318
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_image_check_sar : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94db0%Z 32%nat TEmpty.
Lemma t_av_image_check_sar_ok : table_ok Plain.M.loaded_segments t_av_image_check_sar.
Proof.
  assert (E : t_av_image_check_sar = build_table Plain.M.loaded_segments 0x94db0%Z 32%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_image_copy_plane : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94e30%Z 66%nat TEmpty.
Lemma t_image_copy_plane_ok : table_ok Plain.M.loaded_segments t_image_copy_plane.
Proof.
  assert (E : t_image_copy_plane = build_table Plain.M.loaded_segments 0x94e30%Z 66%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94f38%Z 22%nat TEmpty.
Lemma t_av_image_copy_ok : table_ok Plain.M.loaded_segments t_av_image_copy.
Proof.
  assert (E : t_av_image_copy = build_table Plain.M.loaded_segments 0x94f38%Z 22%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_image_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94f90%Z 140%nat TEmpty.
Lemma t_image_copy_ok : table_ok Plain.M.loaded_segments t_image_copy.
Proof.
  assert (E : t_image_copy = build_table Plain.M.loaded_segments 0x94f90%Z 140%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x95340%Z 36%nat TEmpty.
Lemma t_av_frame_alloc_ok : table_ok Plain.M.loaded_segments t_av_frame_alloc.
Proof.
  assert (E : t_av_frame_alloc = build_table Plain.M.loaded_segments 0x95340%Z 36%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x953d0%Z 15%nat TEmpty.
Lemma t_av_frame_free_ok : table_ok Plain.M.loaded_segments t_av_frame_free.
Proof.
  assert (E : t_av_frame_free = build_table Plain.M.loaded_segments 0x953d0%Z 15%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_unref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9540c%Z 76%nat TEmpty.
Lemma t_av_frame_unref_ok : table_ok Plain.M.loaded_segments t_av_frame_unref.
Proof.
  assert (E : t_av_frame_unref = build_table Plain.M.loaded_segments 0x9540c%Z 76%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_get_buffer : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x957a8%Z 153%nat TEmpty.
Lemma t_av_frame_get_buffer_ok : table_ok Plain.M.loaded_segments t_av_frame_get_buffer.
Proof.
  assert (E : t_av_frame_get_buffer = build_table Plain.M.loaded_segments 0x957a8%Z 153%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_ref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x95a0c%Z 147%nat TEmpty.
Lemma t_av_frame_ref_ok : table_ok Plain.M.loaded_segments t_av_frame_ref.
Proof.
  assert (E : t_av_frame_ref = build_table Plain.M.loaded_segments 0x95a0c%Z 147%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_frame_copy_props : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x95c58%Z 149%nat TEmpty.
Lemma t_frame_copy_props_ok : table_ok Plain.M.loaded_segments t_frame_copy_props.
Proof.
  assert (E : t_frame_copy_props = build_table Plain.M.loaded_segments 0x95c58%Z 149%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x95eac%Z 118%nat TEmpty.
Lemma t_av_frame_copy_ok : table_ok Plain.M.loaded_segments t_av_frame_copy.
Proof.
  assert (E : t_av_frame_copy = build_table Plain.M.loaded_segments 0x95eac%Z 118%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_replace : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96084%Z 224%nat TEmpty.
Lemma t_av_frame_replace_ok : table_ok Plain.M.loaded_segments t_av_frame_replace.
Proof.
  assert (E : t_av_frame_replace = build_table Plain.M.loaded_segments 0x96084%Z 224%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_move_ref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96404%Z 42%nat TEmpty.
Lemma t_av_frame_move_ref_ok : table_ok Plain.M.loaded_segments t_av_frame_move_ref.
Proof.
  assert (E : t_av_frame_move_ref = build_table Plain.M.loaded_segments 0x96404%Z 42%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_new_side_data : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x964ac%Z 24%nat TEmpty.
Lemma t_av_frame_new_side_data_ok : table_ok Plain.M.loaded_segments t_av_frame_new_side_data.
Proof.
  assert (E : t_av_frame_new_side_data = build_table Plain.M.loaded_segments 0x964ac%Z 24%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_get_side_data : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9650c%Z 7%nat TEmpty.
Lemma t_av_frame_get_side_data_ok : table_ok Plain.M.loaded_segments t_av_frame_get_side_data.
Proof.
  assert (E : t_av_frame_get_side_data = build_table Plain.M.loaded_segments 0x9650c%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_remove_side_data : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96528%Z 7%nat TEmpty.
Lemma t_av_frame_remove_side_data_ok : table_ok Plain.M.loaded_segments t_av_frame_remove_side_data.
Proof.
  assert (E : t_av_frame_remove_side_data = build_table Plain.M.loaded_segments 0x96528%Z 7%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_apply_cropping : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96544%Z 227%nat TEmpty.
Lemma t_av_frame_apply_cropping_ok : table_ok Plain.M.loaded_segments t_av_frame_apply_cropping.
Proof.
  assert (E : t_av_frame_apply_cropping = build_table Plain.M.loaded_segments 0x96544%Z 227%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_calc_cropping_offsets : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x968d0%Z 73%nat TEmpty.
Lemma t_calc_cropping_offsets_ok : table_ok Plain.M.loaded_segments t_calc_cropping_offsets.
Proof.
  assert (E : t_calc_cropping_offsets = build_table Plain.M.loaded_segments 0x968d0%Z 73%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_side_data_remove : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x969f4%Z 50%nat TEmpty.
Lemma t_av_frame_side_data_remove_ok : table_ok Plain.M.loaded_segments t_av_frame_side_data_remove.
Proof.
  assert (E : t_av_frame_side_data_remove = build_table Plain.M.loaded_segments 0x969f4%Z 50%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_side_data_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96abc%Z 38%nat TEmpty.
Lemma t_av_frame_side_data_free_ok : table_ok Plain.M.loaded_segments t_av_frame_side_data_free.
Proof.
  assert (E : t_av_frame_side_data_free = build_table Plain.M.loaded_segments 0x96abc%Z 38%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_ff_frame_side_data_add_from_buf : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96b54%Z 52%nat TEmpty.
Lemma t_ff_frame_side_data_add_from_buf_ok : table_ok Plain.M.loaded_segments t_ff_frame_side_data_add_from_buf.
Proof.
  assert (E : t_ff_frame_side_data_add_from_buf = build_table Plain.M.loaded_segments 0x96b54%Z 52%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_frame_side_data_clone : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x96c24%Z 203%nat TEmpty.
Lemma t_av_frame_side_data_clone_ok : table_ok Plain.M.loaded_segments t_av_frame_side_data_clone.
Proof.
  assert (E : t_av_frame_side_data_clone = build_table Plain.M.loaded_segments 0x96c24%Z 203%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
