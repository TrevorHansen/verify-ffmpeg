(* Rea port: copied from omx-clap-core/fuzz_state/proofs/lib/Reusable/Q/YT02.v for ANULL, module paths changed. *)
From Stdlib Require Import ZArith List.
From ProofKit.Reusable Require Import YK11 YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d YH02 YN2b.
From Exp Require Import ReaT01 ReaX08 ReaY03 ReaV02.
From Exp Require Import ReaDefs ReaW0c.
Section a. Context {fx : PropExec.FPState} {rc : YM05.RunCeil}.
Theorem src0_realloc_realizes : MREF_T -> realloc_realizes src0_msyms (MRx src0_msyms).
Proof using. intros MREF. exact (realloc_by_class (realloc_small realloc_fb_gen) (realloc_k3b MREF)). Qed.
End a.
