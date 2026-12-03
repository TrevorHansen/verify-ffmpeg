(* SPDX-License-Identifier: MIT *)
(** Pieces of the code table for 35 functions, 1999 instructions; written by proof-kit's gen_text.py from the binary's symbol fact.
    t_av_sha_update: av_sha_update, 57 instructions at 0x92034, libavutil/sha.c:316-343
    t_av_sha_final: av_sha_final, 161 instructions at 0x92118, libavutil/sha.c:320-358,libavutil/bswap.h:64-71
    t_av_get_pix_fmt_name: av_get_pix_fmt_name, 12 instructions at 0x9239c, libavutil/pixdesc.c:3405-3407
    t_av_get_pix_fmt: av_get_pix_fmt, 87 instructions at 0x923cc, libavutil/pixdesc.c:3395-3433
    t_av_pix_fmt_desc_get: av_pix_fmt_desc_get, 10 instructions at 0x92528, libavutil/pixdesc.c:3486-3489
    t_av_pix_fmt_count_planes: av_pix_fmt_count_planes, 40 instructions at 0x92550, libavutil/pixdesc.c:3525-3537
    t_av_alpha_mode_name: av_alpha_mode_name, 10 instructions at 0x92690, libavutil/pixdesc.c:3950-3952
    t_av_get_sample_fmt_name: av_get_sample_fmt_name, 9 instructions at 0x926b8, libavutil/samplefmt.c:54-57
    t_av_get_sample_fmt: av_get_sample_fmt, 29 instructions at 0x926dc, libavutil/samplefmt.c:60-67
    t_av_get_planar_sample_fmt: av_get_planar_sample_fmt, 14 instructions at 0x92750, libavutil/samplefmt.c:88-94
    t_av_get_bytes_per_sample: av_get_bytes_per_sample, 12 instructions at 0x92788, libavutil/samplefmt.c:110-112
    t_av_sample_fmt_is_planar: av_sample_fmt_is_planar, 11 instructions at 0x927b8, libavutil/samplefmt.c:116-120
    t_av_samples_get_buffer_size: av_samples_get_buffer_size, 61 instructions at 0x927e4, libavutil/samplefmt.c:111-152
    t_av_samples_copy: av_samples_copy, 83 instructions at 0x928d8, libavutil/samplefmt.c:111-244
    t_av_strerror: av_strerror, 48 instructions at 0x92a24, libavutil/error.c:135-151
    t_av_hwframe_transfer_data: av_hwframe_transfer_data, 135 instructions at 0x936c8, libavutil/hwcontext.c:390-512
    t_av_hwframe_get_buffer: av_hwframe_get_buffer, 75 instructions at 0x938f4, libavutil/hwcontext.c:515-576
    t_av_hwframe_map: av_hwframe_map, 146 instructions at 0x93a20, libavutil/hwcontext.c:802-877
    t_av_buffer_default_free: av_buffer_default_free, 2 instructions at 0x93d40, libavutil/buffer.c:74-75
    t_av_buffer_alloc: av_buffer_alloc, 47 instructions at 0x93d48, libavutil/buffer.c:36-92
    t_av_buffer_allocz: av_buffer_allocz, 20 instructions at 0x93e04, libavutil/buffer.c:95-102
    t_av_buffer_ref: av_buffer_ref, 20 instructions at 0x93e54, libavutil/buffer.c:105-116
    t_av_buffer_unref: av_buffer_unref, 32 instructions at 0x93ea4, libavutil/buffer.c:122-146
    t_av_buffer_realloc: av_buffer_realloc, 132 instructions at 0x93f54, libavutil/buffer.c:36-232
    t_av_buffer_replace: av_buffer_replace, 86 instructions at 0x94164, libavutil/buffer.c:106-258
    t_av_buffer_pool_init: av_buffer_pool_init, 33 instructions at 0x94360, libavutil/buffer.c:285-301
    t_av_buffer_pool_uninit: av_buffer_pool_uninit, 59 instructions at 0x943e4, libavutil/buffer.c:305-346
    t_av_buffer_pool_get: av_buffer_pool_get, 128 instructions at 0x944d0, libavutil/buffer.c:36-428
    t_pool_release_buffer: pool_release_buffer, 49 instructions at 0x946d0, libavutil/buffer.c:305-363
    t_av_image_get_linesize: av_image_get_linesize, 70 instructions at 0x94794, libavutil/imgutils.c:39-87
    t_av_image_fill_linesizes: av_image_fill_linesizes, 82 instructions at 0x948ac, libavutil/imgutils.c:39-109
    t_av_image_fill_plane_sizes: av_image_fill_plane_sizes, 75 instructions at 0x949f4, libavutil/imgutils.c:113-143
    t_av_image_fill_pointers: av_image_fill_pointers, 57 instructions at 0x94b20, libavutil/imgutils.c:147-176
    t_av_image_check_size: av_image_check_size, 46 instructions at 0x94c04, libavutil/imgutils.c:291-320
    t_av_image_check_size2: av_image_check_size2, 61 instructions at 0x94cbc, libavutil/imgutils.c:290-316
*)
From Stdlib Require Import ZArith Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude.
From ProofKit.Reusable Require Import YP02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.
Definition t_av_sha_update : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92034%Z 57%nat TEmpty.
Lemma t_av_sha_update_ok : table_ok Plain.M.loaded_segments t_av_sha_update.
Proof.
  assert (E : t_av_sha_update = build_table Plain.M.loaded_segments 0x92034%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_sha_final : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92118%Z 161%nat TEmpty.
Lemma t_av_sha_final_ok : table_ok Plain.M.loaded_segments t_av_sha_final.
Proof.
  assert (E : t_av_sha_final = build_table Plain.M.loaded_segments 0x92118%Z 161%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_pix_fmt_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x9239c%Z 12%nat TEmpty.
Lemma t_av_get_pix_fmt_name_ok : table_ok Plain.M.loaded_segments t_av_get_pix_fmt_name.
Proof.
  assert (E : t_av_get_pix_fmt_name = build_table Plain.M.loaded_segments 0x9239c%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_pix_fmt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x923cc%Z 87%nat TEmpty.
Lemma t_av_get_pix_fmt_ok : table_ok Plain.M.loaded_segments t_av_get_pix_fmt.
Proof.
  assert (E : t_av_get_pix_fmt = build_table Plain.M.loaded_segments 0x923cc%Z 87%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_pix_fmt_desc_get : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92528%Z 10%nat TEmpty.
Lemma t_av_pix_fmt_desc_get_ok : table_ok Plain.M.loaded_segments t_av_pix_fmt_desc_get.
Proof.
  assert (E : t_av_pix_fmt_desc_get = build_table Plain.M.loaded_segments 0x92528%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_pix_fmt_count_planes : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92550%Z 40%nat TEmpty.
Lemma t_av_pix_fmt_count_planes_ok : table_ok Plain.M.loaded_segments t_av_pix_fmt_count_planes.
Proof.
  assert (E : t_av_pix_fmt_count_planes = build_table Plain.M.loaded_segments 0x92550%Z 40%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_alpha_mode_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92690%Z 10%nat TEmpty.
Lemma t_av_alpha_mode_name_ok : table_ok Plain.M.loaded_segments t_av_alpha_mode_name.
Proof.
  assert (E : t_av_alpha_mode_name = build_table Plain.M.loaded_segments 0x92690%Z 10%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_sample_fmt_name : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x926b8%Z 9%nat TEmpty.
Lemma t_av_get_sample_fmt_name_ok : table_ok Plain.M.loaded_segments t_av_get_sample_fmt_name.
Proof.
  assert (E : t_av_get_sample_fmt_name = build_table Plain.M.loaded_segments 0x926b8%Z 9%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_sample_fmt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x926dc%Z 29%nat TEmpty.
Lemma t_av_get_sample_fmt_ok : table_ok Plain.M.loaded_segments t_av_get_sample_fmt.
Proof.
  assert (E : t_av_get_sample_fmt = build_table Plain.M.loaded_segments 0x926dc%Z 29%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_planar_sample_fmt : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92750%Z 14%nat TEmpty.
Lemma t_av_get_planar_sample_fmt_ok : table_ok Plain.M.loaded_segments t_av_get_planar_sample_fmt.
Proof.
  assert (E : t_av_get_planar_sample_fmt = build_table Plain.M.loaded_segments 0x92750%Z 14%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_get_bytes_per_sample : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92788%Z 12%nat TEmpty.
Lemma t_av_get_bytes_per_sample_ok : table_ok Plain.M.loaded_segments t_av_get_bytes_per_sample.
Proof.
  assert (E : t_av_get_bytes_per_sample = build_table Plain.M.loaded_segments 0x92788%Z 12%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_sample_fmt_is_planar : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x927b8%Z 11%nat TEmpty.
Lemma t_av_sample_fmt_is_planar_ok : table_ok Plain.M.loaded_segments t_av_sample_fmt_is_planar.
Proof.
  assert (E : t_av_sample_fmt_is_planar = build_table Plain.M.loaded_segments 0x927b8%Z 11%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_samples_get_buffer_size : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x927e4%Z 61%nat TEmpty.
Lemma t_av_samples_get_buffer_size_ok : table_ok Plain.M.loaded_segments t_av_samples_get_buffer_size.
Proof.
  assert (E : t_av_samples_get_buffer_size = build_table Plain.M.loaded_segments 0x927e4%Z 61%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_samples_copy : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x928d8%Z 83%nat TEmpty.
Lemma t_av_samples_copy_ok : table_ok Plain.M.loaded_segments t_av_samples_copy.
Proof.
  assert (E : t_av_samples_copy = build_table Plain.M.loaded_segments 0x928d8%Z 83%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_strerror : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x92a24%Z 48%nat TEmpty.
Lemma t_av_strerror_ok : table_ok Plain.M.loaded_segments t_av_strerror.
Proof.
  assert (E : t_av_strerror = build_table Plain.M.loaded_segments 0x92a24%Z 48%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_hwframe_transfer_data : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x936c8%Z 139%nat TEmpty.
Lemma t_av_hwframe_transfer_data_ok : table_ok Plain.M.loaded_segments t_av_hwframe_transfer_data.
Proof.
  assert (E : t_av_hwframe_transfer_data = build_table Plain.M.loaded_segments 0x936c8%Z 139%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_hwframe_get_buffer : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x938f4%Z 75%nat TEmpty.
Lemma t_av_hwframe_get_buffer_ok : table_ok Plain.M.loaded_segments t_av_hwframe_get_buffer.
Proof.
  assert (E : t_av_hwframe_get_buffer = build_table Plain.M.loaded_segments 0x938f4%Z 75%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_hwframe_map : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93a20%Z 146%nat TEmpty.
Lemma t_av_hwframe_map_ok : table_ok Plain.M.loaded_segments t_av_hwframe_map.
Proof.
  assert (E : t_av_hwframe_map = build_table Plain.M.loaded_segments 0x93a20%Z 146%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_default_free : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93d40%Z 2%nat TEmpty.
Lemma t_av_buffer_default_free_ok : table_ok Plain.M.loaded_segments t_av_buffer_default_free.
Proof.
  assert (E : t_av_buffer_default_free = build_table Plain.M.loaded_segments 0x93d40%Z 2%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_alloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93d48%Z 47%nat TEmpty.
Lemma t_av_buffer_alloc_ok : table_ok Plain.M.loaded_segments t_av_buffer_alloc.
Proof.
  assert (E : t_av_buffer_alloc = build_table Plain.M.loaded_segments 0x93d48%Z 47%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_allocz : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93e04%Z 20%nat TEmpty.
Lemma t_av_buffer_allocz_ok : table_ok Plain.M.loaded_segments t_av_buffer_allocz.
Proof.
  assert (E : t_av_buffer_allocz = build_table Plain.M.loaded_segments 0x93e04%Z 20%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_ref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93e54%Z 20%nat TEmpty.
Lemma t_av_buffer_ref_ok : table_ok Plain.M.loaded_segments t_av_buffer_ref.
Proof.
  assert (E : t_av_buffer_ref = build_table Plain.M.loaded_segments 0x93e54%Z 20%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_unref : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93ea4%Z 32%nat TEmpty.
Lemma t_av_buffer_unref_ok : table_ok Plain.M.loaded_segments t_av_buffer_unref.
Proof.
  assert (E : t_av_buffer_unref = build_table Plain.M.loaded_segments 0x93ea4%Z 32%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_realloc : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x93f54%Z 132%nat TEmpty.
Lemma t_av_buffer_realloc_ok : table_ok Plain.M.loaded_segments t_av_buffer_realloc.
Proof.
  assert (E : t_av_buffer_realloc = build_table Plain.M.loaded_segments 0x93f54%Z 132%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_replace : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94164%Z 86%nat TEmpty.
Lemma t_av_buffer_replace_ok : table_ok Plain.M.loaded_segments t_av_buffer_replace.
Proof.
  assert (E : t_av_buffer_replace = build_table Plain.M.loaded_segments 0x94164%Z 86%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_pool_init : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94360%Z 33%nat TEmpty.
Lemma t_av_buffer_pool_init_ok : table_ok Plain.M.loaded_segments t_av_buffer_pool_init.
Proof.
  assert (E : t_av_buffer_pool_init = build_table Plain.M.loaded_segments 0x94360%Z 33%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_pool_uninit : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x943e4%Z 59%nat TEmpty.
Lemma t_av_buffer_pool_uninit_ok : table_ok Plain.M.loaded_segments t_av_buffer_pool_uninit.
Proof.
  assert (E : t_av_buffer_pool_uninit = build_table Plain.M.loaded_segments 0x943e4%Z 59%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_buffer_pool_get : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x944d0%Z 128%nat TEmpty.
Lemma t_av_buffer_pool_get_ok : table_ok Plain.M.loaded_segments t_av_buffer_pool_get.
Proof.
  assert (E : t_av_buffer_pool_get = build_table Plain.M.loaded_segments 0x944d0%Z 128%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_pool_release_buffer : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x946d0%Z 49%nat TEmpty.
Lemma t_pool_release_buffer_ok : table_ok Plain.M.loaded_segments t_pool_release_buffer.
Proof.
  assert (E : t_pool_release_buffer = build_table Plain.M.loaded_segments 0x946d0%Z 49%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_get_linesize : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94794%Z 70%nat TEmpty.
Lemma t_av_image_get_linesize_ok : table_ok Plain.M.loaded_segments t_av_image_get_linesize.
Proof.
  assert (E : t_av_image_get_linesize = build_table Plain.M.loaded_segments 0x94794%Z 70%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_fill_linesizes : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x948ac%Z 82%nat TEmpty.
Lemma t_av_image_fill_linesizes_ok : table_ok Plain.M.loaded_segments t_av_image_fill_linesizes.
Proof.
  assert (E : t_av_image_fill_linesizes = build_table Plain.M.loaded_segments 0x948ac%Z 82%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_fill_plane_sizes : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x949f4%Z 75%nat TEmpty.
Lemma t_av_image_fill_plane_sizes_ok : table_ok Plain.M.loaded_segments t_av_image_fill_plane_sizes.
Proof.
  assert (E : t_av_image_fill_plane_sizes = build_table Plain.M.loaded_segments 0x949f4%Z 75%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_fill_pointers : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94b20%Z 57%nat TEmpty.
Lemma t_av_image_fill_pointers_ok : table_ok Plain.M.loaded_segments t_av_image_fill_pointers.
Proof.
  assert (E : t_av_image_fill_pointers = build_table Plain.M.loaded_segments 0x94b20%Z 57%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_check_size : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94c04%Z 46%nat TEmpty.
Lemma t_av_image_check_size_ok : table_ok Plain.M.loaded_segments t_av_image_check_size.
Proof.
  assert (E : t_av_image_check_size = build_table Plain.M.loaded_segments 0x94c04%Z 46%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
Definition t_av_image_check_size2 : ctable := Eval vm_compute in build_table Plain.M.loaded_segments 0x94cbc%Z 61%nat TEmpty.
Lemma t_av_image_check_size2_ok : table_ok Plain.M.loaded_segments t_av_image_check_size2.
Proof.
  assert (E : t_av_image_check_size2 = build_table Plain.M.loaded_segments 0x94cbc%Z 61%nat TEmpty) by (vm_compute; reflexivity).
  rewrite E. apply build_table_ok0. lia.
Qed.
