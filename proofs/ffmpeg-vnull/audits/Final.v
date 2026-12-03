(* Exact typed endpoints; full native compilation and fresh audits required. *)
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From NativeWorld Require Import NativeRunImage.
From NativeWorld.VSkel Require VsFull.
From NativeWorld.FnPc Require FV_final.
From NativeWorld.Finish Require VExactFinal.

Definition VNULL_PLAIN_HALTS : Statements.plain_halts :=
 NativeWorld.Finish.VExactFinal.vnull_plain_halts_final.

Definition VNULL_NO_LEAK_COUNT : forall image : NativeRunImage,
 @NativeWorld.VSkel.VsFull.vnull_contract_nl_on image (fun _ => True) :=
 @NativeWorld.FnPc.FV_final.vnull_no_leak_fg.

Definition VNULL_NO_LEAK_EXACT : forall image : NativeRunImage,
 @NativeWorld.Finish.VExactFinal.vnull_contract_exact_on image (fun _ => True) :=
 @NativeWorld.Finish.VExactFinal.vnull_no_leak_exact_fg.
