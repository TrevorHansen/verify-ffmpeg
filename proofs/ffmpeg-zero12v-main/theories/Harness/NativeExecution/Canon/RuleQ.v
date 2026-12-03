(* RuleQ: PROVED (definitions and composition lemmas).
   Content: mruleL_okGQ (rule soundness under a side condition on the resource parameters),
   pre_okR, and the composition mrule_of_outcomesGR (a table is sound if its arms realise the contract's outcomes).
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/RuleQ.v (logical NativeWorld.Exp.Canon.RuleQ); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).  The decoder-local inputs it imports
   (NativeWorld.Exp.Canon.Params: FMT, CODEC, WAK, STEP, CS, VS, PIXDESC, AL_JT, pf) are written per decoder.
   Generated from runs/canon-template3/src/gen/RuleQ.v by runs/canon-template3/scripts/mk_templates.py
   (history: runs/canon-adapters{,2,3}, runs/canon-template{,2,3}, runs/canon-widen).
   Checked: Dune build at format 7 (CLJR) in a private root copy; scratch compiles at formats 75 and 0 against the
   R210 image with CLJR's get_buffer chain renamed onto it.  No Admitted / Axiom; assumptions of the end theorems:
   Rocq primitives, Classical_Prop.classic, FunctionalExtensionality.functional_extensionality_dep. *)
Require NativeWorld.Exp.DrvJCDefs.
Require NativeWorld.Exp.DrvJ2Sound.
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlBig7.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgSnd.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv2PmSite.
Require NativeWorld.Exp.Drv2Sound.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv5Lem.
Require NativeWorld.Exp.Drv5Site.
Require NativeWorld.Exp.Drv5Sound.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S0.
Require NativeWorld.Exp.Drv6S1.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6S3.
Require NativeWorld.Exp.Drv6S4.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvBDefs.
Require NativeWorld.Exp.DrvCoal.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvFSite2.
Require NativeWorld.Exp.DrvFSound.
Require NativeWorld.Exp.DrvJ2Cfg.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPPay.
Require NativeWorld.Exp.DrvPSite.
Require NativeWorld.Exp.DrvPSound.
Require NativeWorld.Exp.DrvPost.
Require NativeWorld.Exp.DrvPostS.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvRSound.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvSound.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvVDefs.
Require NativeWorld.Exp.DrvVLin.
Require NativeWorld.Exp.DrvVSite.
Require NativeWorld.Exp.DrvVSound.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWLin.
Require NativeWorld.Exp.DrvWSite.
Require NativeWorld.Exp.DrvWSound.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.JoinSound.
Require NativeWorld.Exp.LeafRel.
Require NativeWorld.Exp.LeafSite.
Require NativeWorld.Exp.LeafWr.
Require NativeWorld.Exp.LinDrv.
Require NativeWorld.Exp.Mset0.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.ReaSite.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation FNULL_ok := (@NativeWorld.Exp.DrvPost.FNULL_ok native_image_ctx) (only parsing).
Local Notation FREE_POST_ok := (@NativeWorld.Exp.DrvPost.FREE_POST_ok native_image_ctx) (only parsing).
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HI1 := (@NativeWorld.Lib.Reusable.YN06.HI1 native_image_ctx) (only parsing).
Local Notation HL1 := (@NativeWorld.Lib.Reusable.YN0n.HL1 native_image_ctx) (only parsing).
Local Notation HP1 := (@NativeWorld.Lib.Reusable.YN0x.HP1 native_image_ctx) (only parsing).
Local Notation HP2 := (@NativeWorld.Lib.Reusable.YN0x.HP2 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Hbs := (@NativeWorld.Exp.ReaY02.Hbs native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Hmd := (@NativeWorld.Exp.ReaY02.Hmd native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation Inv2_factsU := (@NativeWorld.Exp.DrvWSound.Inv2_factsU native_image_ctx) (only parsing).
Local Notation Inv2_gotoP := (@NativeWorld.Exp.DrvPSound.Inv2_gotoP native_image_ctx) (only parsing).
Local Notation Inv2_k := (@NativeWorld.Exp.DrvWSound.Inv2_k native_image_ctx) (only parsing).
Local Notation Inv2_reord := (@NativeWorld.Exp.DrvWSound.Inv2_reord native_image_ctx) (only parsing).
Local Notation InvL := (@NativeWorld.Exp.DrvLRSound.InvL native_image_ctx) (only parsing).
Local Notation InvL_coal := (@NativeWorld.Exp.DrvLRSound.InvL_coal native_image_ctx) (only parsing).
Local Notation Inv_add_cond := (@NativeWorld.Exp.DrvSound.Inv_add_cond native_image_ctx) (only parsing).
Local Notation Inv_shrink := (@NativeWorld.Exp.Drv6S4.Inv_shrink native_image_ctx) (only parsing).
Local Notation MC0_sitef := (@NativeWorld.Exp.DrvPSite.MC0_sitef native_image_ctx) (only parsing).
Local Notation MCP_sitef := (@NativeWorld.Exp.DrvPPay.MCP_sitef native_image_ctx) (only parsing).
Local Notation MSV_sitef := (@NativeWorld.Exp.DrvPSite.MSV_sitef native_image_ctx) (only parsing).
Local Notation PM6_SOME_ok := (@NativeWorld.Exp.Drv6S2.PM6_SOME_ok native_image_ctx) (only parsing).
Local Notation PayloadInv := (@NativeWorld.Exp.DrvPPay.PayloadInv native_image_ctx) (only parsing).
Local Notation REA6_ok := (@NativeWorld.Exp.Drv6S2.REA6_ok native_image_ctx) (only parsing).
Local Notation block_sep_check_mono := (@NativeWorld.Exp.Drv6S1.block_sep_check_mono native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation driveJ_ok := (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) (only parsing).
Local Notation free_check := (@NativeWorld.Exp.DrvDefs.free_check native_image_ctx) (only parsing).
Local Notation free_check_mono := (@NativeWorld.Exp.Drv6S1.free_check_mono native_image_ctx) (only parsing).
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation free_hints_spec := (@NativeWorld.Exp.DrvSound.free_hints_spec native_image_ctx) (only parsing).
Local Notation free_sitef := (@NativeWorld.Exp.LeafSite.free_sitef native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation node_runJ := (@NativeWorld.Exp.DrvJ2Cfg.node_runJ native_image_ctx) (only parsing).
Local Notation node_runL := (@NativeWorld.Exp.DrvLRSound.node_runL native_image_ctx) (only parsing).
Local Notation pay_agree := (@NativeWorld.Exp.DrvPSound.pay_agree native_image_ctx) (only parsing).
Local Notation pay_env := (@NativeWorld.Exp.DrvPPay.pay_env native_image_ctx) (only parsing).
Local Notation pay_free := (@NativeWorld.Exp.DrvPPay.pay_free native_image_ctx) (only parsing).
Local Notation pay_new := (@NativeWorld.Exp.DrvPPay.pay_new native_image_ctx) (only parsing).
Local Notation pay_wfr := (@NativeWorld.Exp.DrvPPay.pay_wfr native_image_ctx) (only parsing).
Local Notation pm6_check := (@NativeWorld.Exp.Drv6Defs.pm6_check native_image_ctx) (only parsing).
Local Notation pmV_hints := (@NativeWorld.Exp.DrvWDefs.pmV_hints native_image_ctx) (only parsing).
Local Notation pm_hints := (@NativeWorld.Exp.DrvDefs.pm_hints native_image_ctx) (only parsing).
Local Notation pm_hints_spec := (@NativeWorld.Exp.DrvSound.pm_hints_spec native_image_ctx) (only parsing).
Local Notation pm_hints_spec2 := (@NativeWorld.Exp.LeafRel.pm_hints_spec2 native_image_ctx) (only parsing).
Local Notation pm_hints_tabs := (@NativeWorld.Exp.DrvPost.pm_hints_tabs native_image_ctx) (only parsing).
Local Notation pm_site04_allf := (@NativeWorld.Exp.DrvFSite1.pm_site04_allf native_image_ctx) (only parsing).
Local Notation rel_envL := (@NativeWorld.Exp.DrvLRRel.rel_envL native_image_ctx) (only parsing).
Local Notation rel_freeL := (@NativeWorld.Exp.DrvLRRel.rel_freeL native_image_ctx) (only parsing).
Local Notation rel_gotoL := (@NativeWorld.Exp.DrvLRRel.rel_gotoL native_image_ctx) (only parsing).
Local Notation rel_pmL := (@NativeWorld.Exp.DrvLRRel.rel_pmL native_image_ctx) (only parsing).
Local Notation rel_rnL := (@NativeWorld.Exp.DrvLRRel.rel_rnL native_image_ctx) (only parsing).
Local Notation rel_wfrL := (@NativeWorld.Exp.DrvLRRel.rel_wfrL native_image_ctx) (only parsing).
Local Notation rel_wrL := (@NativeWorld.Exp.DrvLRRel.rel_wrL native_image_ctx) (only parsing).
Local Notation rn6_check := (@NativeWorld.Exp.Drv6Defs.rn6_check native_image_ctx) (only parsing).
Local Notation rnV_hints := (@NativeWorld.Exp.DrvWDefs.rnV_hints native_image_ctx) (only parsing).
Local Notation rn_hints := (@NativeWorld.Exp.DrvRDefs.rn_hints native_image_ctx) (only parsing).
Local Notation rn_hints_spec := (@NativeWorld.Exp.DrvRSound.rn_hints_spec native_image_ctx) (only parsing).
Local Notation rn_hints_spec2 := (@NativeWorld.Exp.DrvFSound.rn_hints_spec2 native_image_ctx) (only parsing).
Local Notation runJ := (@NativeWorld.Exp.DrvJ2Defs.runJ native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation scan_preP := (@NativeWorld.Exp.DrvPDefs.scan_preP native_image_ctx) (only parsing).
Local Notation scan_stepL := (@NativeWorld.Exp.DrvLRSound.scan_stepL native_image_ctx) (only parsing).
Local Notation site_check_k_mono := (@NativeWorld.Exp.Drv6S1.site_check_k_mono native_image_ctx) (only parsing).
Local Notation site_check_ks_mono := (@NativeWorld.Exp.Drv6S1.site_check_ks_mono native_image_ctx) (only parsing).
Local Notation site_check_ks_sound := (@NativeWorld.Exp.PmSiteB.site_check_ks_sound native_image_ctx) (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation sv_denot_agree := (@NativeWorld.Lib.Reusable.YN1y.sv_denot_agree native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvJ2Sound.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* DrvJ2Sound: soundness of DrvJ2Defs.driveJ_ok (driveP_ok with the config view of the >1024 entry, DrvJ2Defs.runJ),
   with DrvLRSound's frame invariant InvL and driveB's per-state allocator invariant RK, as DrvKSound.driveK_sound:
   the proof is driveK_sound's with node_runL replaced by DrvJ2Cfg.node_runJ in the generic cases (the view's
   insertion and drop keep InvL; IL_ins needs the entry env's data streams to satisfy cfg_ed, hypothesis CFG0).
   The leaf continuation, the targets' continuations, certLR_ok and certB_live are DrvKSound's. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs DrvSound DrvPost DrvPostS DrvCoal DrvMR.
From Exp Require Import ResA ResB.
From NativeWorld.Exp Require Import Drv2PmSite Drv2Defs Drv2Sound.
From Exp Require Import ReaDefs.
From NativeWorld.Exp Require Import ReaSite.
From Exp Require Import ReaRes.
From NativeWorld.Exp Require ReaTop.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require YN2b.
From NativeWorld.Exp Require Import DrvRDefs DrvRSound.
From NativeWorld.Exp Require Import Mset0 Mset1 RnBig0.
From Exp Require Import RnBig1.
From NativeWorld.Exp Require Import AlBig4 AlBig7 Drv5Defs Drv5Lem Drv5Site Drv5Sound DrvLSite.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL02.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require Import JoinSound DrvLDefs DrvLSound.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvSDefs.
From NativeWorld.Exp Require JoinDefs.
From Exp Require Import LinFM LinCov LinExit.
From NativeWorld.Exp Require Import LinDrv.
From NativeWorld.Exp Require Import Drv6Defs Drv6S0 Drv6S1 Drv6S2 Drv6S3 Drv6SDefs Drv6S4.
From Exp Require EngY LinStep.
From NativeWorld.Exp Require Import DrvUDefs DrvVDefs DrvVLin DrvVSite DrvVSound DrvBDefs.
From Exp Require Import DrvBRes.
From Exp Require Bal7a.
From NativeWorld.Exp Require Import LeafWr LeafRel LeafSite DrvFSite1 DrvPSite DrvPPay.
From NativeWorld.Exp Require Import DrvWDefs DrvWLin DrvWSite DrvWSound DrvPDefs DrvPSound DrvLRRel DrvLRDefs.
From NativeWorld.Exp Require DrvFSound DrvFSite2.
From NativeWorld.Exp Require Import DrvLRSound.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvJCDefs DrvJCSound.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
Require Exp.FnBaseH.
From LinuxProcessSemantics.Riscv Require Import Decode DecodeC Sem Fpu.
From NativeWorld.Exp Require Import DrvLRSoundW.
From Exp Require Import ZdenBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Link Require Import SiteZero SiteAlloc PatFacts LinkLib.
From NativeWorld.Exp Require Import ZERO12VRulesBase ZERO12VRules AvLogEnt.
From NativeWorld.ZERO12V.Codec.Lang Require CallKit.
Require NativeWorld.ZERO12V.Codec.Link.Dec4Room.
Require NativeWorld.Lib.ZAllocator NativeWorld.Exp.VnWire.
From Stdlib Require Import Classical_Prop.

Require NativeWorld.Exp.FfgbRo NativeWorld.Exp.AvLogImg NativeWorld.Exp.AvPreAll NativeWorld.Exp.AlPre NativeWorld.Exp.RsRun NativeWorld.Exp.BaRun2.
Require NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Spec NativeWorld.ZERO12V.Codec.GetBuffer.FgbProps NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec Y216SpecNl Y216Spec2Nl GbSpec3.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz2.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbHarness.
From NativeWorld.ZERO12V.Codec.Log Require Import AvLog.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VCodecFacts.
Local Notation TAPI rc := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation gbx := NativeWorld.Exp.Drv6S1.gbx (only parsing).
Local Notation AP := NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Spec.ALLOC_PIXELS_G (only parsing).
From NativeWorld.ZERO12V.Codec.Lang Require Import CallKit.
Require NativeWorld.ZERO12V.Codec.Lang.MChain NativeWorld.ZERO12V.Codec.Alloc.RoomChain.
From NativeWorld.ZERO12V.Codec.Link Require Import PatFacts.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
Require NativeWorld.Lib.Reusable.YN0d.
From ProofKit.Reusable Require YO0a.
Require ProofKit.Reusable.YO10 ProofKit.Reusable.YO0c.
From Stdlib Require Znumtheory.
From NativeWorld.ZERO12V.Codec.Link Require Import WinPat.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FgbG2d NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec6 NativeWorld.ZERO12V.Codec.GetBuffer.FgbSok3.
Require NativeWorld.ZERO12V.Codec.Y216.Y216Impl0.
From NativeWorld.Exp.Canon Require GbFmt.
From NativeWorld.Exp.Canon Require Import Params Fg2SpecP.
From NativeWorld.Exp.Canon Require Import FfgbP.
From NativeWorld.Exp.Canon Require Import DecCanon.
From NativeWorld.Exp.Canon Require Import CanonV.
From NativeWorld.ZERO12V.Codec.Lang Require Import Conseq.
From NativeWorld.Exp Require Import DrvJCGDefs DrvJCGSound.
Require NativeWorld.Exp.PostK.
(* RuleQ: CLJR Link/CljrRuleQ.v body verbatim (generic infrastructure) *)
(* ---- CljrRuleQ.v body (CLJR installed text, substituted by scripts/liftP.py) ---- *)
Local Notation pblk_disj := (@NativeWorld.Exp.DrvPPay.pblk_disj native_image_ctx) (only parsing).

Definition wchk2 (P : sstate -> list (nat * sv) -> nat -> bool) (R : srule2) : srule2 :=
  MkRule2 (r2_pc R) (fun ss gs ra k => r2_check R ss gs ra k && P ss gs k) (r2_state R) (r2_gs R) (r2_k R) (r2_req R).
(* ================= rule soundness under a side condition on the resource parameters =================
   mruleL_okG quantifies over EVERY resource context rctx hmax Lm sb Ub Mg N.  The success class of the decode rule
   needs room for a chain of ten allocations, which rctx's single room clause does not give for every parameter choice
   (Dec4Room's header); the driver only ever uses its rules at the one rctx of the run (the section parameters of
   DrvJCGSound.driveJCG_sound), so soundness under a side condition Q on the parameters is what the composition needs.
   mruleL_okGQ Q is mruleL_okG with the extra premise Q hmax Lm sb Ub Mg N; mruleL_okG_Q: every rule sound in the old
   sense is sound in the new one; mruleL_okGQ_T: with Q = True it is mruleL_okG. *)
Definition rparams : Type := Z -> Z -> Z -> nat -> nat -> Z -> Prop.
Section q. Context {rc : RunCeil}.
Definition mruleL_okGQ (Q : rparams) (API : AllocAPI B) (g : nat) (Rs : list srule2) : Prop :=
  Forall (fun R => forall k, (k <= r2_k R k)%nat) Rs /\
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N,
  Q hmax Lm sb Ub Mg N ->
  InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k -> (A_PN < k)%nat ->
  Forall (fun R => r2_check R ss gs ra k = true /\ req_ok (r2_req R ss) N) Rs ->
  rctx hmax Lm sb Ub Mg N -> RK hmax Lm Ub A (length gs) -> (length gs + g <= Mg)%nat ->
  Forall (fun R => forall E' ms' md' L' A', env_agree k E E' ->
     InvL API E0 mem0 md0 L0 A0 gb0 STK E' (r2_state R ss ra k) ms' md' L' A' (gbx E' (r2_gs R ss k gs)) (r2_k R k) ->
     RK hmax Lm Ub A' (length (r2_gs R ss k gs)) ->
     realizes zsegs (mkCfg ms' md') T) Rs ->
  realizes zsegs (mkCfg ms md) T.
Lemma mruleL_okG_Q : forall Q API g Rs, mruleL_okG API g Rs -> mruleL_okGQ Q API g Rs.
Proof.
intros Q API g Rs [H1 H2]. split; [exact H1|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N _.
exact (H2 E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N).
Qed.
Lemma mruleL_okGQ_T : forall API g Rs, mruleL_okGQ (fun _ _ _ _ _ _ => True) API g Rs -> mruleL_okG API g Rs.
Proof.
intros API g Rs [H1 H2]. split; [exact H1|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N.
exact (H2 E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N I).
Qed.
End q.

Section comb. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Variable Args : Type.
Variable S : scontract Args.
Variable PC : Z.
Variable G : glink Args.
Variable Q : rparams.
Definition pre_okR (g : nat) (Rs : list srule2) : Prop :=
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N,
  Q hmax Lm sb Ub Mg N ->
  InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k -> (A_PN < k)%nat ->
  Forall (fun R => r2_check R ss gs ra k = true /\ req_ok (r2_req R ss) N) Rs ->
  rctx hmax Lm sb Ub Mg N -> RK hmax Lm Ub A (length gs) -> (length gs + g <= Mg)%nat ->
  mkCfg ms md = f_entry PC (cstate ms md L A) /\ getr (ms_regs ms) 1%bv = Z_to_bv 64 ra /\
  exists a, G E ss ms md L A gs k a /\ fc_pre (to_fc API S) (cstate ms md L A) a /\
            (forall h' x, ~ sc_exit S (HS L A (ms_mem ms) md) a h' x).
Lemma pre_okR_of : forall g Rs, pre_ok API Args S PC G (fun ss gs ra k => forallb (fun R => r2_check R ss gs ra k) Rs) ->
  pre_okR g Rs.
Proof.
intros g Rs H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N _ HI Hk Hc _ _ _.
apply (H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra HI Hk). apply forallb_forall. intros R HR.
rewrite Forall_forall in Hc. exact (proj1 (Hc R HR)).
Qed.
Theorem mrule_of_outcomesGR : forall (g : nat) (cases : list (srule2 * (hstate -> Args -> hstate -> Z -> Prop))),
  s_holds API S PC ->
  Forall (fun c => forall k, (k <= r2_k (fst c) k)%nat) cases ->
  pre_okR g (map fst cases) ->
  (forall h a h' r, sc_pre S h a -> sc_ret S h a h' r -> Exists (fun c => snd c h a h' r) cases) ->
  Forall (fun c => out_realG API Args S G g (fst c) (snd c)) cases ->
  mruleL_okGQ Q API g (map fst cases).
Proof.
intros g cases SH Hmono Hpre Hcov Hout. split.
{ rewrite Forall_map. exact Hmono. }
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HQ HI Hk Hchk Hrc HR Hlen HK.
destruct (Hpre E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N HQ HI Hk Hchk Hrc HR Hlen)
  as (Hcfg & Hra & a & HG & Hfpre & Hnox).
rewrite Forall_map in Hchk, HK. rewrite Forall_forall in Hchk, HK, Hout.
rewrite Hcfg.
apply (fc_holds_use (to_fc API S) PC (cstate ms md L A) a T SH Hfpre).
2:{ intros s' xpc Hx. exfalso. cbn [to_fc fc_exit] in Hx. destruct Hx as (_ & h' & _ & Hx).
    exact (Hnox h' xpc Hx). }
intros s' Hret. cbn [to_fc fc_ret] in Hret. destruct Hret as (Hstd & Hscrw & h' & Hoffs & Hsret).
pose proof Hfpre as (_ & _ & Hsp). cbn [to_fc fc_pre] in Hsp.
pose proof (Hcov _ a h' _ Hsp Hsret) as Hex. apply Exists_exists in Hex as (c & Hc & Hcase).
destruct (Hout c Hc E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s' HI Hk
  (proj1 (Hchk c Hc)) (proj2 (Hchk c Hc)) Hrc HR Hlen HG Hfpre Hstd Hscrw h' Hoffs Hcase) as (E' & HA & HI' & HR').
unfold f_at. cbn [cstate s_regs]. rewrite Hra.
exact (HK c Hc E' _ _ _ _ HA HI' HR').
Qed.
Lemma wchk2_realG : forall g P R case,
  out_realG API Args S G g R case -> out_realG API Args S G g (wchk2 P R) case.
Proof.
intros g P R case H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s' HI Hk Hc.
cbn [wchk2 r2_check] in Hc. apply andb_prop in Hc as [Hc _]. exact (H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s' HI Hk Hc).
Qed.
End comb.

End NativeWorldImage.
