From ProofKit.Reusable Require Import YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d YL01.
From NativeWorld Require Import NativeRunImage YH02.
From NativeWorld.Lib Require ZAllocatorCore.

Definition VNULL_RUNTIME_ALLOCATOR_API :
 forall (image : NativeRunImage) (rc : RunCeil),
 @AllocAPI rc (@NativeWorld.YH02.src0_msyms image) :=
 @NativeWorld.Lib.ZAllocatorCore.tgt_API.

Definition VNULL_RUNTIME_ALLOCATOR_EXTRA :
 forall (image : NativeRunImage) (rc : RunCeil),
 AllocExtra (@NativeWorld.YH02.src0_msyms image)
 (@aa_MR rc (@NativeWorld.YH02.src0_msyms image) (VNULL_RUNTIME_ALLOCATOR_API image rc)) :=
 @NativeWorld.Lib.ZAllocatorCore.tgt_allocator_extra.
