(* CanonWG: PROVED: canon_sound.
   Content: table-level soundness of DEC_CANON p (mruleL_okGQ Q4 API (CANON_GROW p) (DEC_CANON p)) from s_holds,
   COVER, CANON_PRE, CANON_HELD, CANON_OK false/true.  canon_cov is a tautology (each canonical outcome is an arm);
   the real coverage obligation is COVER, a proof about the decoder's own contract.
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/CanonWG.v (logical NativeWorld.Exp.Canon.CanonWG); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).  The decoder-local inputs it imports
   (NativeWorld.Exp.Canon.Params: FMT, CODEC, WAK, STEP, CS, VS, PIXDESC, AL_JT, pf) are written per decoder.
   Generated from runs/canon-template3/src/gen/CanonWG.v by runs/canon-template3/scripts/mk_templates.py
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
Require NativeWorld.Lib.ZAllocator NativeWorld.Exp.VnWire.
From NativeWorld.ZERO12V.Codec.Y216 Require Import GbSpec3.
From NativeWorld.ZERO12V.Codec.Lang Require CallKit.
Require NativeWorld.ZERO12V.Codec.Link.Dec4Room.
From Stdlib Require Import Classical_Prop.
From NativeWorld.Exp.Canon Require Import RuleQ FailP.
Require NativeWorld.Exp.Canon.DecCanon NativeWorld.Exp.Canon.CanonV.
Import Canon.CanonV.
(* CanonWG: stage 1 CanonW over the generic text (no CLJR Link import) *)
Section g. Context {rc : RunCeil}.
(* CDecW.Gc_cf / case_inval / case_fail (copied verbatim) *)
Lemma Gc_cf : forall E ss ms md L A gs k a, Gc E ss ms md L A gs k a ->
  cfc a = (bv_unsigned (getr (ms_regs ms) 10%bv), bv_unsigned (getr (ms_regs ms) 11%bv)).
Proof. intros E ss ms md L A gs k [[[[[[[c f] g] p] sz] w] ht] d] (-> & -> & _). reflexivity. Qed.
Definition case_inval (h : hstate) (_ : Args8) (h' : hstate) (r : Z) : Prop :=
  Z_to_bv 64 r = Z_to_bv 64 Canon.DecCanon.Q_INVALIDDATA /\ hsame (fun _ => False) h h'.
Definition case_fail (code : Z) (h : hstate) (a : Args8) (h' : hstate) (r : Z) : Prop := tfail3 code (cfc a) h h' r.
Local Notation API := (TAPI rc) (only parsing).
Local Notation AXr := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) (only parsing).
Local Notation Q4 := NativeWorld.ZERO12V.Codec.Link.Dec4Room.Q4 (only parsing).

Variable D : Canon.CanonV.dec_contract.
Local Notation p := (Canon.CanonV.dc_p D) (only parsing).
Local Notation c_held := (Canon.CanonV.c_held D) (only parsing).
Local Notation c_ok := (Canon.CanonV.c_ok D) (only parsing).

(* the canonical outcome vocabulary, one disjunct per arm *)
Definition canon_ret (h : hstate) (a : Args8) (h' : hstate) (r : Z) : Prop :=
  case_inval h a h' r \/ case_fail (-22) h a h' r \/ case_fail (-12) h a h' r \/ c_held h a h' r \/
  c_ok false h a h' r \/ c_ok true h a h' r.
Definition canon_cases : list (srule2 * (hstate -> Args8 -> hstate -> Z -> Prop)) :=
  [(Canon.DecCanon.wchk2 (Canon.DecCanon.cdec_chk p) (Canon.DecCanon.CR_clean p), case_inval); (Canon.DecCanon.wchk2 (Canon.DecCanon.cdec_chk p) (Canon.DecCanon.CR_buf p (-22)), case_fail (-22));
   (Canon.DecCanon.wchk2 (Canon.DecCanon.cdec_chk p) (Canon.DecCanon.CR_buf p (-12)), case_fail (-12)); (Canon.DecCanon.wchk2 (Canon.DecCanon.cdec_chk p) (Canon.DecCanon.CR_held p), c_held);
   (Canon.DecCanon.wchk2 (Canon.DecCanon.cdec_chk p) (Canon.DecCanon.CR_ok p false), c_ok false); (Canon.DecCanon.wchk2 (Canon.DecCanon.cdec_chk p) (Canon.DecCanon.CR_ok p true), c_ok true)].
Lemma canon_cases_eq : Canon.DecCanon.DEC_CANON p = map fst canon_cases.
Proof. reflexivity. Qed.
(* THE COVERAGE GATE (PLAYBOOK stage 11): each canonical outcome is realised by an arm of the table *)
Theorem canon_cov : forall h a h' r, canon_ret h a h' r -> Exists (fun c => snd c h a h' r) canon_cases.
Proof.
intros h a h' r H. unfold canon_cases.
destruct H as [H|[H|[H|[H|[H|H]]]]];
  [apply Exists_cons_hd | do 1 apply Exists_cons_tl; apply Exists_cons_hd | do 2 apply Exists_cons_tl; apply Exists_cons_hd
  | do 3 apply Exists_cons_tl; apply Exists_cons_hd | do 4 apply Exists_cons_tl; apply Exists_cons_hd
  | do 5 apply Exists_cons_tl; apply Exists_cons_hd]; exact H.
Qed.

(* the success sites add 3n+1 ghost blocks, for every n *)
Lemma flat3_len : forall {X Y : Type} (f : X -> list Y) l, (forall x, length (f x) = 3%nat) -> length (flat_map f l) = (3 * length l)%nat.
Proof. intros X Y f l Hf. induction l as [|x l IH]; [reflexivity|]. cbn [flat_map]. rewrite length_app, Hf, IH. cbn [length]. lia. Qed.
Lemma new_len : forall k, length (Canon.DecCanon.new_gsn p k) = Canon.DecCanon.CANON_GROW p.
Proof.
intros k. unfold Canon.DecCanon.new_gsn, Canon.DecCanon.CANON_GROW. rewrite length_app, flat3_len, length_seq; [cbn [length]; lia|].
intros i. reflexivity.
Qed.

Section s.
Variable Sd : scontract Args8.                  (* the decoder's decode contract, any form *)
Hypothesis HSTK : sc_stk Sd = Canon.DecCanon.cp_stk p.
Hypothesis STK0 : 0 <= Canon.DecCanon.cp_stk p.
(* the decoder supplies: every return of its contract is a canonical outcome (its refinement into the vocabulary) *)
Definition COVER : Prop := forall h a h' r, sc_pre Sd h a -> sc_ret Sd h a h' r -> canon_ret h a h' r.
(* the three adapters, over the decoder's contract (CLJR: CDEC_PREK / CDEC_HUGEK / CDEC_OKK at p_cljr) *)
Definition CANON_PRE : Prop := pre_okR API Args8 Sd (Canon.DecCanon.cp_pc p) Gc Q4 (Canon.DecCanon.CANON_GROW p) (Canon.DecCanon.DEC_CANON p).

Theorem out_clean : out_realG API Args8 Sd Gc (Canon.DecCanon.CANON_GROW p) (Canon.DecCanon.CR_clean p) case_inval.
Proof.
assert (S0 : 0 <= sc_stk Sd) by (rewrite HSTK; exact STK0).
apply out_real_G. unfold Canon.DecCanon.CR_clean, Canon.DecCanon.N_cinval. rewrite <- HSTK.
exact (zrule_same_real API AXr Args8 Sd _ Gc _ Canon.DecCanon.Q_INVALIDDATA KSTEP S0).
Qed.
Theorem out_buf : forall code, out_realG API Args8 Sd Gc (Canon.DecCanon.CANON_GROW p) (Canon.DecCanon.CR_buf p code) (case_fail code).
Proof.
intros code. assert (S0 : 0 <= sc_stk Sd) by (rewrite HSTK; exact STK0).
apply out_real_G. unfold Canon.DecCanon.CR_buf. rewrite <- HSTK.
exact (R_tfail2K_real API AXr Args8 Sd _ cfc Gc Gc_cf code KSTEP S0).
Qed.
Lemma out_alloc : forall N case, (forall ss k, a_new N ss k = Canon.DecCanon.new_gsn p k) -> as_ok API Args8 Sd (Canon.DecCanon.cp_pc p) Gc N case ->
  out_realG API Args8 Sd Gc (Canon.DecCanon.CANON_GROW p) (arule (Canon.DecCanon.cp_stk p) (Canon.DecCanon.cp_pc p) N) case.
Proof.
intros N case HN H. assert (S0 : 0 <= sc_stk Sd) by (rewrite HSTK; exact STK0). rewrite <- HSTK.
apply (asite_out_realG API AXr Args8 Sd _ Gc N (Canon.DecCanon.CANON_GROW p) case S0); [|exact H].
intros ss k. rewrite HN, new_len. lia.
Qed.

Theorem canon_sound : s_holds API Sd (Canon.DecCanon.cp_pc p) -> COVER -> CANON_PRE -> Canon.CanonV.CANON_HELD D Sd -> Canon.CanonV.CANON_OK D Sd false -> Canon.CanonV.CANON_OK D Sd true ->
  mruleL_okGQ Q4 API (Canon.DecCanon.CANON_GROW p) (Canon.DecCanon.DEC_CANON p).
Proof.
intros SH CV Hpre AH A4 A5. unfold CANON_PRE in Hpre. rewrite canon_cases_eq in *.
apply (mrule_of_outcomesGR API Args8 Sd (Canon.DecCanon.cp_pc p) Gc Q4 (Canon.DecCanon.CANON_GROW p) canon_cases SH).
- repeat constructor; intros k; cbn [fst Canon.DecCanon.wchk2 r2_k Canon.DecCanon.CR_clean Canon.DecCanon.CR_buf Canon.DecCanon.CR_held Canon.DecCanon.CR_ok zrule arule]; lia.
- exact Hpre.
- intros h a h' r Hp Hr. exact (canon_cov h a h' r (CV h a h' r Hp Hr)).
- constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]]]]; cbn [fst snd];
    apply wchk2_realG.
  + exact out_clean.
  + exact (out_buf (-22)).
  + exact (out_buf (-12)).
  + exact (out_alloc (Canon.DecCanon.NC_hugeK p) c_held (fun _ _ => eq_refl) AH).
  + exact (out_alloc (Canon.DecCanon.NC_tokK p false) (c_ok false) (fun _ _ => eq_refl) A4).
  + exact (out_alloc (Canon.DecCanon.NC_tokK p true) (c_ok true) (fun _ _ => eq_refl) A5).
Qed.
End s.
End g.
End NativeWorldImage.
