From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.ReaT01.
Require NativeWorld.Exp.ReaV02.
Require NativeWorld.Exp.ReaW0c.
Require NativeWorld.Exp.ReaX08.
Require NativeWorld.Exp.ReaY03.
Require NativeWorld.YH02.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation MREF_T := (@NativeWorld.Exp.ReaW0c.MREF_T native_image_ctx) (only parsing).
Local Notation realloc_by_class := (@NativeWorld.Exp.ReaT01.realloc_by_class native_image_ctx) (only parsing).
Local Notation realloc_fb_gen := (@NativeWorld.Exp.ReaY03.realloc_fb_gen native_image_ctx) (only parsing).
Local Notation realloc_k3b := (@NativeWorld.Exp.ReaV02.realloc_k3b native_image_ctx) (only parsing).
Local Notation realloc_small := (@NativeWorld.Exp.ReaX08.realloc_small native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
(* Rea port: copied from omx-clap-core/fuzz_state/proofs/lib/Reusable/Q/YT02.v for ANULL, module paths changed. *)
From Stdlib Require Import ZArith List.
From ProofKit.Reusable Require Import YK11 YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d.
From NativeWorld Require Import YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN2b.
From NativeWorld.Exp Require Import ReaT01 ReaX08 ReaY03 ReaV02.
From Exp Require Import ReaDefs.
From NativeWorld.Exp Require Import ReaW0c.
Section a. Context {fx : PropExec.FPState} {rc : YM05.RunCeil}.
Theorem src0_realloc_realizes : MREF_T -> realloc_realizes src0_msyms (MRx src0_msyms).
Proof using native_image_ctx. intros MREF. exact (realloc_by_class (realloc_small realloc_fb_gen) (realloc_k3b MREF)). Qed.
End a.

End NativeWorldImage.
