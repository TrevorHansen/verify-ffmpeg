(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* FfgbOkJoinP: PROVED: ffgb_ok_joined.
   Content: the success contract with the callback discharged by Fg2OkP_4.fgb2_okd_P_holds.
   Template of the three-plane buffer-path set ffgb3 (ProofKit, FFmpeg/Composition/Ffgb3), rendered into a decoder
   root by stage_canon.py --set ffgb3 as theories/Harness/NativeExecution/Ffgb3/FfgbOkJoinP.v (logical
   NativeWorld.Exp.Ffgb3.FfgbOkJoinP); substitutions ZERO12V_fuzzer / ZERO12V only.  Requires the decode-rule set canon rendered
   in the same root (GbFmt, Fg2SpecP, FfgbP, FfgbEP) and the decoder-local NativeWorld.Exp.Canon.Params.
   Descends from CLJR (in-progress-proofs/ffmpeg-cljr-main) theories/new (CLJR joins the same two theorems inside its Gb411 modules);
   generator chain: hand-written once in runs/ffgb-generic (src/join/FfgbOkJoinP.v).
   Template made by runs/ffgb-template/scripts/mk_templates.py.  Comments below that name format 7 / codec 36 / 411
   are inherited from the CLJR text and describe its format-7 instance.
   Checked: Dune build at format 7 (CLJR) in a private root copy; scratch compiles at formats 75 and 0 on the R210
   image.  No Admitted / Axiom; end theorems assume only the Rocq primitives and Classical_Prop.classic. *)
From NativeWorld.ZERO12V.Codec.BigS Require FgbProps2GS.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.images Require Plain.
From NativeWorld Require Import YH00 YH02 ZImage.
From Exp Require Import StepX LoopCov LoopX ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtBFrame Y216Nest Y216NestArith.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
From Exp Require Import FnBaseH.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec Y216Impl0.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv FnRet CallSiteK CallKit.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbArith Gb2Spec Gb2Eng Gb2SpecN.
From NativeWorld.Exp Require Import FfgbRo FfgbSites.
From NativeWorld.ZERO12V.Codec.Lang Require Import ImgRo.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec ZdenW.
From Exp Require Import ReEntry.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FgbE FgbCall FgbEinval FgbCsNeg FgbUnref FgbProps FgbS FgbOkLem.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FgbSok.
Require NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr2 NativeWorld.ZERO12V.Codec.Alloc.Ba2 NativeWorld.ZERO12V.Codec.Alloc.AllocFacts.
Require NativeWorld.ZERO12V.Codec.Lang.MChain.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VCodecFacts.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FgbSok2 FgbSegUn FgbSok3 FgbProps2 FgbEinv3 FgbEinv4 FgbSok4 FgbRes FgbG2d FgbSok5.
Require NativeWorld.ZERO12V.Codec.Alloc.Rs NativeWorld.Exp.AvPreAll NativeWorld.Exp.AlPre NativeWorld.Exp.RsRun.
From ProofKit.Reusable Require Import YO0r.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YH03.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216SpecNl.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbHarness.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz2.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz3.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec5 FgbOkAux FgbOkPre FfgbSpec6.
From NativeWorld.Exp.Ffgb3 Require Import FgbOkPreP.
Require NativeWorld.Exp.Ffgb3.FgbSokP.
From NativeWorld.Exp.Ffgb3 Require Import FgbSP FgbSokP_2 FgbSokP_3 FgbSokP_4 FgbSokP_5.
Require NativeWorld.ZERO12V.Codec.BigG.Fg2ArG NativeWorld.ZERO12V.Codec.BigG.SokDims.
From NativeWorld.Exp.Canon Require GbFmt.
From NativeWorld.Exp.Canon Require Params.
From NativeWorld.Exp.Canon Require Import Fg2SpecP.
From NativeWorld.Exp.Ffgb3 Require Import Fg2CbSpecP.
From NativeWorld.Exp.Canon Require Import FfgbP.
From NativeWorld.Exp.Ffgb3 Require Import FfgbGenP.
From NativeWorld.Exp.Ffgb3 Require Import FgbSokP_6.
From NativeWorld.Exp.Ffgb3 Require Fg2OkP_1 Fg2OkP_4.
Import ListNotations.
Open Scope Z_scope.
Module MC := NativeWorld.ZERO12V.Codec.Lang.MChain.
Module BZ2 := NativeWorld.ZERO12V.Codec.Alloc.Bz2.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Hypothesis AX : AllocExtra B (aa_MR API).
Hypothesis ERRNO_LOW : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.
Hypothesis CTXO : forall L A m md x, aa_MR API L A m md -> ctxX x -> owned B L A x.
Variables (rowY rowC : Z -> Z).
Hypothesis ROWS : forall w, 1 <= w < 2 ^ 21 -> 0 <= rowY w <= GbFmt.ls0f Params.pf w /\ 0 <= rowC w <= GbFmt.ls12f Params.pf w.
Hypothesis ALLOC_img : forall i, 0 <= i < 16 -> in_img B (ALLOC_PIXELS_G + i).
Hypothesis ALLOC_ctx : forall i, 0 <= i < 16 -> ~ (ms_ctx B <= ALLOC_PIXELS_G + i < ms_ctx B + CTX_SIZE).
Hypothesis ALLOC_static : forall i, 0 <= i < 16 -> ~ static_owned B (ALLOC_PIXELS_G + i).
Hypothesis ERRNO_blk : forall L A m md p n i, aa_MR API L A m md -> In (p, n) (user_blocks A) -> 0 <= i < n ->
  ~ (errno_addr B <= ptr_addr L p + i < errno_addr B + 4).
Hypothesis BZ : s_holds API BZ2.S_buffer_allocz3 CA_av_buffer_allocz.
Variables (CSstk GBstk RUstk : Z).
Hypothesis CS : s_holds API (S_check_size2_pos CSstk) FFGB_CHECK_SIZE2.
Hypothesis STK : 16 <= CSstk /\ 80 + CSstk <= GBstk /\ 96 <= GBstk.
Hypothesis FP : s_holds API NativeWorld.ZERO12V.Codec.BigS.FgbProps2GS.S_frame_props_c2g FFGB_FRAME_PROPS.
Hypothesis STKP : 80 + FP_STK <= GBstk.
Hypothesis STKG : 80 + NativeWorld.Exp.Ffgb3.Fg2OkP_1.FSTK <= GBstk.
Hypothesis RU : s_holds API (S_rs_unref_null RUstk) FFGB_RS_UNREF.
Hypothesis STKU : 16 <= RUstk /\ 80 + RUstk <= GBstk.
Hypothesis RS : s_holds API NativeWorld.ZERO12V.Codec.Alloc.Rs.S_refstruct_alloc0 FFGB_RS_ALLOC.
Hypothesis STKR : 80 + NativeWorld.ZERO12V.Codec.Alloc.Rs.RS_STACK <= GBstk.
Variable sar_ok : Z -> Z -> Z -> Prop.

(* THE END THEOREM: ff_get_buffer's success contract, post GBok_e6P (NativeWorld.Exp.Canon.FfgbP), at the record's format *)
Theorem ffgb_ok_joined : s_holds API (S_ff_get_buffer_nrP rowY rowC GBstk GBpre_okP (GBok_e6P sar_ok MC.mchain)) FF_GET_BUFFER_PC.
Proof.
apply (ffgb_ok_holds_P API AX ERRNO_LOW CTXO rowY rowC ROWS CSstk GBstk NativeWorld.Exp.Ffgb3.Fg2OkP_1.FSTK RUstk CS STK FP STKP);
  try assumption.
- unfold NativeWorld.Exp.Ffgb3.Fg2OkP_1.FSTK in *. lia.
- unfold NativeWorld.Exp.Ffgb3.Fg2OkP_1.FSTK. lia.
- exact (NativeWorld.Exp.Ffgb3.Fg2OkP_4.fgb2_okd_P_holds API AX ERRNO_LOW ALLOC_img ALLOC_ctx ALLOC_static ERRNO_blk BZ).
Qed.
End c.

(* the decoder-neutral row widths (each row as long as its linesize): ROWS holds at every format of the record *)
Lemma rows_neutral : forall w, 1 <= w < 2 ^ 21 ->
  0 <= GbFmt.ls0f Params.pf w <= GbFmt.ls0f Params.pf w /\ 0 <= GbFmt.ls12f Params.pf w <= GbFmt.ls12f Params.pf w.
Proof. intros w Hw. destruct (ls_rng_P w Hw). lia. Qed.
End NativeWorldImage.
