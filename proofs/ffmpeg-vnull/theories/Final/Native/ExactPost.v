From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL1c.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
From Stdlib Require Import ZArith List Permutation.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics State.
From ProofKit.Reusable Require Import YK11 YO0i YO0f YM05 YI16.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d YO0o YO09 YI14.
From NativeWorld.Lib.Reusable Require Import YL0g YL0i YL1c.
From VFinish Require Import ExactBlocks.

Section generic.
Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable B : malloc_syms.
Variable API : AllocAPI B.
Context {SH : sink_head} {SK : sink_syms}.
Variable HI : (word -> option byte) -> Prop.
Variable RI : astate -> Prop.

(* A reusable bridge from the kit's existing postcondition to exact no-leak.
   No restriction on payload length, allocator strategy or zero-size blocks. *)
Theorem lib_post_xr_exact : forall stk L A regs mem md p n b l L' A' regs' mem' md',
  WF A -> layout_ok L A ->
  lib_post_xr B API HI RI stk L A regs mem md p n b l L' A' regs' mem' md' ->
  (length (user_blocks A') <= length (user_blocks A))%nat ->
  Permutation (live_block_pairs L A) (live_block_pairs L' A').
Proof.
intros stk L A regs mem md p n b l L' A' regs' mem' md' HW HL [[HP _] _] HC.
destruct HP as (_ & _ & _ & _ & _ & _ & _ & Hkeep & _).
apply (exact_blocks_of_count_and_preservation L A L' A' HW HL HC).
exact Hkeep.
Qed.
End generic.
Print Assumptions lib_post_xr_exact.

End NativeWorldImage.
