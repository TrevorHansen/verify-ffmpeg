(* SCRATCH, runtime receipt pending. Exact revision-3 buffer-precondition locality. *)
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZSpec.
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
From Stdlib Require Import ZArith Lia.
From ProofKit.Reusable Require Import YM05.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang LibBase.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec GbFuzz2 GbFuzz3 FgbCsNeg FgbEinval FgbEnomemWst FgbUnref FgbUnrefN GbHarness FgbProps.
From NativeWorld.ZERO12V.Codec.Log Require Import AvLog.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VCodecFacts.
From NativeWorld.Exp.Canon Require Import FfgbEP.
From NativeWorld.Exp Require Import AvLogEnt.
From NativeWorld.Exp.Ffgb3 Require Import FfgbJoinPe Fg2OkP_1.
Require NativeWorld.ZERO12V.Codec.Alloc.Rs.
Open Scope Z_scope.
Set Default Timeout 120.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Section r. Context {rc : RunCeil}.
Definition GBpre := GBpre_jP (@csn_pre native_image_ctx) av_log_pre fu_pre_n GB_STK.
Theorem GB_local : forall h1 h2 cf, hlow_eq h1 h2 -> GBpre h1 cf -> GBpre h2 cf.
Proof.
assert (G : GB_STK = 8624) by reflexivity.
assert (P : FP_STK = 256) by reflexivity.
assert (L : AL_STK = 6320) by reflexivity.
assert (C : CSN_STK = 6384) by reflexivity.
assert (U : FU_STK = 256) by reflexivity.
exact (@GBpre_jPe_local native_image_ctx rc codec_ERRNO_LOW 128 GB_STK ltac:(clear - G; lia) ltac:(clear - G P; lia)
  (@csn_pre native_image_ctx) av_log_pre fu_pre_n CSN_STK AL_STK FU_STK
  csn_pre_stable av_log_pre_low fu_pre_n_stable ltac:(clear - G L C U; lia) NativeWorld.Exp.Canon.OkHelpP.SARC FU_STK av_log_pre_wst2
  ltac:(clear - G U; lia)).
Qed.
End r.
End NativeWorldImage.
