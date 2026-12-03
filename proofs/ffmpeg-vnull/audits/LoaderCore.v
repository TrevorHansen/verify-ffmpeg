From ProofKit.Reusable Require Import YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable
  Require Import YO0d YH02 YL01.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require ZAllocatorCore.

Definition VNULL_LOADER_ALLOCATOR_API :
  forall rc : RunCeil, @AllocAPI rc src0_msyms := @ZAllocatorCore.tgt_API.
Definition VNULL_LOADER_ALLOCATOR_EXTRA :
  forall rc : RunCeil,
    AllocExtra src0_msyms (@aa_MR rc src0_msyms (VNULL_LOADER_ALLOCATOR_API rc)) :=
  @ZAllocatorCore.tgt_allocator_extra.
