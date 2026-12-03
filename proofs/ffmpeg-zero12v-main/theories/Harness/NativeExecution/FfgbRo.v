(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** The read-only image ranges the codec-side contracts of ff_get_buffer and its callees read (inputs of
    Codec/Lang/ImgRo.IMG_RO), by address in this binary (symbol fact of the ZERO12V plain ELF):
      av_pix_fmt_descriptors[47]          0x1d8ed0, 112 bytes (.data.rel.ro)   av_pix_fmt_desc_get(47)
      (avcodec_align_dimensions2's switch-table entry 0x36e5c is NOT in the list: it lies inside the allocator's
       static table range [debruijn32 - 108, + LX_tabs), so it is owned-static and the allocator invariant itself
       fixes it -- VnWire.vnull_TABS gives it as a CImg chunk from MR)
      ff_zero12v_decoder               0x1df060, 192 bytes (.data.rel.ro)   avctx->codec (ff_get_buffer reads
                                                                               +56, +59; frame props the rest)
      GOT words                           0x1f8638, 0x1f8998, 0x1f83fc, 0x1f840c, 0x1f8434, 8 bytes each (.got)
                                          (ff_decode_frame_props / _from_pkt, av_buffer_alloc)
      side_data_map tables                0x2ab38, 16 bytes (.rodata)
    Evidence, not proof: in the three P2 loop heads (ZERO12VHeads.TH_P1, TH_P2z, TH_P2n) every range is a CImg chunk of
    an absolute region (vm_compute of Link/ZERO12VShortClosed.img_chk, 2026-11-17).  The list grows as callee
    contracts are written; a range added here costs nothing to contracts that take IMG_RO through [ro_cell]. *)
From Stdlib Require Import ZArith List.
Import ListNotations.
Open Scope Z_scope.
Definition FFGB_DESC47 : Z := 0x1d8ed0.
Definition FFGB_ALJT47 : Z := 0x36efc.
Definition FFGB_DECODER : Z := 0x1df060.
Definition FFGB_RO : list (Z * Z) :=
  [(FFGB_DESC47, 112); (FFGB_DECODER, 192);
   (0x1f8638, 8); (0x1f8998, 8); (0x1f89f4, 8); (0x1f8a04, 8); (0x1f8a2c, 8); (0x2abb1, 16)].
(* entry points of ff_get_buffer's callees (symbol fact): the codec-side premise statements name them through these *)
Definition FFGB_CHECK_SIZE2 : Z := 0x9d36c.    (* av_image_check_size2 *)
Definition FFGB_FRAME_PROPS : Z := 0x9732c.    (* ff_decode_frame_props *)
Definition FFGB_COUNT_PLANES : Z := 0x94900.   (* av_pix_fmt_count_planes *)
Definition FFGB_RS_UNREF : Z := 0x9c608.       (* av_refstruct_unref *)
Definition FFGB_RS_ALLOC : Z := 0x9c558.       (* av_refstruct_alloc_ext_c *)
Definition FFGB_FRAME_UNREF : Z := 0x99978.    (* av_frame_unref *)
(* the two av_log format strings of ff_get_buffer's EINVAL exit (.rodata) *)
Definition FFGB_FMT_INVALID : Z := 0x1e766.    (* "video_get_buffer: image parameters invalid\n" *)
Definition FFGB_FMT_FAILED : Z := 0x301ad.     (* "get_buffer() failed\n" *)
