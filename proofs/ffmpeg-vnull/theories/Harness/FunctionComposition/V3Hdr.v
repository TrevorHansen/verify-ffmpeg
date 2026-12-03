From NativeWorld Require Import NativeRunImage.
Require NativeWorld.FnPc.FnRulesA.
Require NativeWorld.FnPc.FnSiteV.
Require NativeWorld.FnPc.FnVRules7.
Require NativeWorld.FnPc.V3Props.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.VSkel.VsFull.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation VRULES7 := (@NativeWorld.FnPc.FnVRules7.VRULES7 native_image_ctx) (only parsing).
Local Notation av_freep_live_ok3 := (@NativeWorld.FnPc.V3Props.av_freep_live_ok3 native_image_ctx) (only parsing).
Local Notation av_freep_null_ok3 := (@NativeWorld.FnPc.V3Props.av_freep_null_ok3 native_image_ctx) (only parsing).
Local Notation av_log_set_level_ok3 := (@NativeWorld.FnPc.V3Props.av_log_set_level_ok3 native_image_ctx) (only parsing).
Local Notation av_malloc_ok3 := (@NativeWorld.FnPc.V3Props.av_malloc_ok3 native_image_ctx) (only parsing).
Local Notation av_mallocz_ok3 := (@NativeWorld.FnPc.V3Props.av_mallocz_ok3 native_image_ctx) (only parsing).
Local Notation srule3_ok := (@NativeWorld.FnPc.FnSiteV.srule3_ok native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation vnull_contract_nl_on := (@NativeWorld.VSkel.VsFull.vnull_contract_nl_on native_image_ctx) (only parsing).
From Stdlib Require Import ZArith List.
From LinuxProcessSemantics.LinuxProcessSem Require Import RiscvSemantics.
From LinuxProcessSemantics.Riscv Require Import Fpu.
From ProofKit.Reusable Require Import YM05 YK11.
From NativeWorld.Lib Require Import ZAllocator.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From NativeWorld.VSkel Require Import VsFull.
From NativeWorld.FnPc Require Import FnRulesA FnVRules7 FnSiteV V3Props.
(* V3Hdr (2026-11-13, form-v3 job): INTERFACE FILE for the harness layer over the five extended contracts: the
   statements of the implication theorems, as definitions only.  V3Rules / V3Top prove theorems whose types are
   these bodies; V3Final checks each against its statement (Check (thm : stmt)).  The rule soundness is stated in
   the interface srule3 (FnSiteV), whose continuation also receives vm_only md md'. *)
Definition VRULES7_ok3_from_stmt : Prop :=
  av_log_set_level_ok3 -> av_freep_null_ok3 -> av_freep_live_ok3 -> av_mallocz_ok3 -> av_malloc_ok3 ->
  forall (rc : RunCeil) (fx : FPState), Forall (srule3_ok ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc)) VRULES7.
Definition vnull_zero_from3_stmt : Prop :=
  av_log_set_level_ok3 -> av_freep_null_ok3 -> av_freep_live_ok3 -> av_mallocz_ok3 -> av_malloc_ok3 ->
  vnull_contract_nl_on (fun n => n = 0%Z).
Definition vnull_no_leak_from3_stmt : Prop :=
  av_log_set_level_ok3 -> av_freep_null_ok3 -> av_freep_live_ok3 -> av_mallocz_ok3 -> av_malloc_ok3 ->
  vnull_contract_nl_on (fun _ => True).
Definition vnull_plain_halts_from3_stmt : Prop :=
  av_log_set_level_ok3 -> av_freep_null_ok3 -> av_freep_live_ok3 -> av_mallocz_ok3 -> av_malloc_ok3 ->
  Statements.plain_halts.

End NativeWorldImage.
