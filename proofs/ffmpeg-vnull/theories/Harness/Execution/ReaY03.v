(* Rea port: copied from omx-clap-core/fuzz_state/proofs/lib/Reusable/Q/YY03.v for ANULL, module paths changed. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From ProofKit.Reusable Require Import YK11.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN0i YN10 YN23 YN0x.
From Exp Require Import ReaW06 ReaW0a ReaY00 ReaY02.
From ProofKit.Reusable Require Import YM05.
From Exp Require Import ReaDefs.
Section a. Context {fx : PropExec.FPState} {rc : YM05.RunCeil}.
Theorem realloc_fb_gen : OBL_fb_gen.
Proof using.
exact (fb_gen_of_api (src0_malloc_impl (src0_malloc_realizes_of_hyps src0_alloc_meta src0_alloc_slot))
(src0_free_impl src0_free_realizes_closed) src0_memcpy_spec).
Qed.
End a.
