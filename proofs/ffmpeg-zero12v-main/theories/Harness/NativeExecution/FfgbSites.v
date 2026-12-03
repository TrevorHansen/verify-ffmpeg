(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** Code addresses of the ZERO12V plain ELF used by the codec-side proofs of av_image_check_size2's refusal
    (Codec/GetBuffer/FgbCsNeg) and av_frame_unref on a defaulted frame (Codec/GetBuffer/FgbUnref): callee entries,
    return addresses and format-string addresses (symbol facts and engine-run facts of this binary). *)
From Stdlib Require Import ZArith.
Open Scope Z_scope.

(* av_image_check_size2: the return addresses of its two av_log calls and their format strings (.rodata) *)
Definition CS_RA_INVALID : Z := 0x9d404.     (* after av_log(.., "Picture size %ux%u is invalid\n", ..) *)
Definition CS_FMT_INVALID : Z := 0x136d3.
Definition CS_RA_MAXPIX : Z := 0x9d45c.      (* after av_log(.., "Picture size %ux%u exceeds ..", ..) *)
Definition CS_FMT_MAXPIX : Z := 0x19baa.

(* av_frame_unref's callees on a frame without references (their code is run with the caller) *)
Definition FU_SIDE_DATA_FREE : Z := 0x9b028.  (* av_frame_side_data_free *)
Definition FU_BUFFER_UNREF : Z := 0x9bb84.    (* av_buffer_unref *)
Definition FU_FREEP : Z := 0x842c4.           (* av_freep *)
Definition FU_AV_FREE : Z := 0x84108.         (* av_free *)
Definition FU_FREE : Z := 0x1bf574.           (* free *)
Definition FU_LIBC_FREE : Z := 0x1bf6b8.      (* __libc_free *)
Definition FU_DICT_FREE : Z := 0x89e8c.       (* av_dict_free *)
Definition FU_RS_UNREF : Z := 0x9c608.        (* av_refstruct_unref *)
Definition FU_CHL_UNINIT : Z := 0x859b4.      (* av_channel_layout_uninit *)
Definition FU_RA_MEMSET : Z := 0x99a3c.       (* av_frame_unref's return address after get_frame_defaults' memset *)
Definition FU_RET : Z := 0x99aa4.             (* av_frame_unref's ret *)

(* ff_decode_frame_props (FfgbRo.FFGB_FRAME_PROPS) and the callees run with it (Codec/GetBuffer/FgbProps) *)
Definition FP_FROM_PKT : Z := 0x96dec.        (* ff_decode_frame_props_from_pkt *)
Definition FP_SD_MAP : Z := 0x96ed8.          (* side_data_map *)
Definition FP_CHECK_SAR : Z := 0x9d460.       (* av_image_check_sar *)
Definition FP_SD_GET : Z := 0x9b940.          (* av_frame_side_data_get_c *)
Definition FP_PKT_SD_GET : Z := 0x9e708.      (* av_packet_get_side_data *)
Definition FP_RET : Z := 0x974b8.             (* ff_decode_frame_props's ret *)
Definition SD_GLOBAL_MAP : Z := 0x36d84.      (* ff_sd_global_map, 13 entries of 8 bytes (.rodata) *)

(* ff_get_buffer's success path (Codec/GetBuffer/FgbS): av_pix_fmt_desc_get, called by the inlined
   validate_avframe_allocation, run with the caller (10 instructions) *)
Definition FFGB_DESC_GET : Z := 0x948d8.      (* av_pix_fmt_desc_get *)
