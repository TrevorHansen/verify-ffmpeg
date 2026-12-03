(* OkHelpP: PROVED (helper lemmas).
   Content: memory / pattern / chunk lemmas used by the OK-frame and E-held adapters (patsK_ok, dims_g, ...).
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/OkHelpP.v (logical NativeWorld.Exp.Canon.OkHelpP); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).  The decoder-local inputs it imports
   (NativeWorld.Exp.Canon.Params: FMT, CODEC, WAK, STEP, CS, VS, PIXDESC, AL_JT, pf) are written per decoder.
   Generated from runs/canon-template3/src/gen/OkHelpP.v by runs/canon-template3/scripts/mk_templates.py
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
(* OkHelpP: the helper lemmas of the success adapter, generic (CLJR text, scripts/lift.py) *)
(* ---- CDecOkH.v body (CLJR installed text, substituted by scripts/lift.py) ---- *)

(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/Link/Dec4Ok.v lines 248-269 ---- *)
Lemma le_byte_48 : forall x (k : nat), (k < 4)%nat -> le_byte x 4 k = le_byte x 8 k.
Proof.
intros x k Hk. unfold le_byte. change (8 * Z.of_nat 4) with 32. change (8 * Z.of_nat 8) with 64.
rewrite !Z.shiftr_div_pow2 by lia.
destruct k as [|[|[|[|k]]]]; [| | | |lia]; cbn [Z.of_nat Pos.of_succ_nat Pos.succ Z.mul]; Z.div_mod_to_equations; lia.
Qed.
(* the length of the live-block list grows by one per allocation of a chain *)
Lemma mchain_len : forall A l A', NativeWorld.ZERO12V.Codec.Lang.MChain.mchain A l A' -> length (user_blocks A') = (length (user_blocks A) + length l)%nat.
Proof.
induction 1 as [A | A p n A1 l A' Hs Hc IH]; [cbn; lia|].
destruct Hs as (_ & _ & l1 & l2 & E1 & E2). rewrite IH. cbn [length].
rewrite E1, E2, !length_app. cbn [length]. lia.
Qed.
Lemma mchain_new : forall A l A', NativeWorld.ZERO12V.Codec.Lang.MChain.mchain A l A' -> forall b, In b (user_blocks A') -> In b (user_blocks A) \/ In b l.
Proof.
induction 1 as [A | A p n A1 l A' Hs Hc IH]; intros b Hb; [left; exact Hb|].
destruct (IH b Hb) as [H|H]; [|right; right; exact H].
destruct Hs as (_ & _ & l1 & l2 & E1 & E2). rewrite E1 in H. apply in_app_or in H as [H|[H|H]].
- left. rewrite E2. apply in_or_app. left. exact H.
- right. left. exact H.
- left. rewrite E2. apply in_or_app. right. exact H.
Qed.

(* sizes_req_411: replaced by FfgbP.sizes_reqP (generic; LIFT-EDIT) *)

(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/Link/Dec4Ok.v lines 284-342 ---- *)
Lemma le4_recon' : forall v, v mod 2 ^ 32 =
  le_byte v 4 0 + 2 ^ 8 * le_byte v 4 1 + 2 ^ 16 * le_byte v 4 2 + 2 ^ 24 * le_byte v 4 3.
Proof.
intros v. unfold le_byte. change (8 * Z.of_nat 4) with 32.
change (8 * Z.of_nat 0) with 0. change (8 * Z.of_nat 1) with 8. change (8 * Z.of_nat 2) with 16. change (8 * Z.of_nat 3) with 24.
set (x := v mod 2 ^ 32). assert (Hx : 0 <= x < 2 ^ 32) by (apply Z.mod_pos_bound; lia). clearbody x.
rewrite !Z.shiftr_div_pow2 by lia. rewrite Z.pow_0_r, Z.div_1_r.
Z.div_mod_to_equations. lia.
Qed.
Lemma fld4_inj' : forall m a v1 v2, fld4 m a v1 -> fld4 m a v2 -> v1 mod 2 ^ 32 = v2 mod 2 ^ 32.
Proof.
intros m a v1 v2 H1 H2.
assert (K : forall k, (k < 4)%nat -> le_byte v1 4 k = le_byte v2 4 k).
{ intros k Hk. pose proof (H1 k Hk) as P0. rewrite (H2 k Hk) in P0.
  assert (P : Z_to_bv 8 (le_byte v2 4 k) = Z_to_bv 8 (le_byte v1 4 k)) by congruence.
  apply (f_equal bv_unsigned) in P. rewrite !Z_to_bv_unsigned in P. unfold bv_wrap, bv_modulus in P.
  change (2 ^ Z.of_N 8) with 256 in P.
  assert (R : forall v, 0 <= le_byte v 4 k < 256) by (intros v; unfold le_byte; apply Z.mod_pos_bound; lia).
  rewrite !Z.mod_small in P by apply R. symmetry. exact P. }
rewrite (le4_recon' v1), (le4_recon' v2). rewrite (K 0%nat), (K 1%nat), (K 2%nat), (K 3%nat) by lia. reflexivity.
Qed.

(* the bytes an address names depend on it modulo 2^64 *)
Lemma mbyte_wrap : forall (m : word -> option byte) x y, x mod 2 ^ 64 = y mod 2 ^ 64 -> mbyte zsegs m x = mbyte zsegs m y.
Proof.
intros m x y H. unfold mbyte. replace (Z_to_bv 64 x) with (Z_to_bv 64 y); [reflexivity|].
apply bv_eq. rewrite !Z_to_bv_unsigned. unfold bv_wrap, bv_modulus. change (2 ^ Z.of_N 64) with (2 ^ 64). lia.
Qed.
(* a pointer-shaped term denotes its base plus offset, modulo 2^64 *)
Lemma ptr_den : forall E v b o, sv_ptr v = Some (b, o) -> bv_unsigned (sv_denot E v) = (base_val E b + o) mod 2 ^ 64.
Proof.
intros E v b o H. destruct v; cbn [sv_ptr] in H; try discriminate; injection H as <- <-; rewrite u_den; cbn [zden base_val];
  unfold zcanon, M64; [rewrite Z.mod_mod by lia; rewrite Z.add_0_l; reflexivity|]. rewrite Z.mod_mod by lia. reflexivity.
Qed.
(* ZERO12VRulesBase.val_at: the low four bytes of the value found *)
Lemma val_at_low : forall E m rs b o v, mem_ok zsegs E m rs -> val_at rs b o = Some v ->
  forall i, 0 <= i < 4 -> mbyte zsegs m (base_val E b + o + i) = Some (byte_of_word (sv_denot E v) i).
Proof.
intros E m rs b o v (_ & Hok & _) H. induction rs as [|r t IH]; cbn [val_at] in H; [discriminate|].
inversion Hok as [|? ? Hr Ht]; subst.
destruct (obase_eqb (r_base r) b) eqn:Hb; [|exact (IH Ht H)].
destruct (List.find (is_val o) (r_chunks r)) as [c|] eqn:Hf; [|exact (IH Ht H)].
apply find_some in Hf as [Hin Hc]. injection H as <-.
apply obase_eqb_eq in Hb. destruct Hr as (_ & _ & _ & Hch). rewrite Forall_forall in Hch.
unfold is_val in Hc. apply orb_prop in Hc as [Hc|Hc].
- apply andb_prop in Hc as [Ho Hw]. apply Z.eqb_eq in Ho.
  destruct (c_val c) as [w' v'| l | |] eqn:Hcv; try discriminate.
  apply andb_prop in Hw as [Hw1 Hw2]. apply N.leb_le in Hw1.
  intros i Hi. destruct (Hch c Hin i ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-. unfold NativeWorld.Exp.ZERO12VRulesBase.val_of. rewrite Hcv. rewrite Hb, Ho in B2. exact B2.
- destruct (c_val c) as [| l | |] eqn:Hcv; try discriminate.
  apply andb_prop in Hc as [Ho1 Ho2]. apply Z.leb_le in Ho1, Ho2.
  intros i Hi. destruct (Hch c Hin (o + i - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-. unfold NativeWorld.Exp.ZERO12VRulesBase.val_of. rewrite Hcv.
  rewrite Hb in B2. replace (base_val E b + c_off c + (o + i - c_off c)) with (base_val E b + o + i) in B2 by lia. rewrite B2.
  f_equal. unfold byte_of_word. replace (bv_unsigned (sv_denot E (SLit 0))) with 0 by (rewrite u_den; reflexivity).
  rewrite Z.shiftr_0_l. reflexivity.
Qed.


(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/Link/Dec4Mem.v lines 249-440 ---- *)
Lemma addr_eq : forall a b, 0 <= a < 2 ^ 64 -> 0 <= b < 2 ^ 64 -> a mod 2 ^ 64 = b mod 2 ^ 64 -> a = b.
Proof. intros a b Ha Hb H. rewrite !Z.mod_small in H by lia. exact H. Qed.
Lemma in_wrange_rng : forall E m rs x, mem_ok zsegs E m rs -> in_wrange E rs x -> 0 <= x < 2 ^ 64.
Proof.
intros E m rs x (Hwf & Hok & _) (r & Hr & Hx). rewrite Forall_forall in Hok. destruct (Hok r Hr) as (R1 & R2 & _).
pose proof (regions_wf_In _ r Hwf Hr) as Wr. apply region_wf_facts in Wr as (W1 & W2 & _). destruct W2 as [W2|W2]; lia.
Qed.
Definition in_cellsb (E : env) (cells : list pcell) (x : Z) : bool :=
  existsb (fun cl => let '(b, o, n, _) := cl in (base_val E b + o <=? x) && (x <? base_val E b + o + n)) cells.
Lemma in_cellsb_iff : forall E cells x, in_cellsb E cells x = true <-> in_cells E cells x.
Proof.
intros E cells x. unfold in_cellsb, in_cells. rewrite existsb_exists. split.
- intros ([[[b o] n] new] & Hin & H). apply andb_prop in H as [H1 H2]. apply Z.leb_le in H1. apply Z.ltb_lt in H2.
  exists b, o, n, new. split; [exact Hin | lia].
- intros (b & o & n & new & Hin & Hx). exists (b, o, n, new). split; [exact Hin|].
  apply andb_true_intro. split; [apply Z.leb_le | apply Z.ltb_lt]; lia.
Qed.
Lemma bv_rt : forall x, 0 <= x < 2 ^ 64 -> bv_unsigned (Z_to_bv 64 x) = x.
Proof. intros x Hx. rewrite Z_to_bv_unsigned. unfold bv_wrap, bv_modulus. change (2 ^ Z.of_N 64) with (2 ^ 64). apply Z.mod_small. exact Hx. Qed.
Lemma wr_some : forall (m : word -> option byte) x b, m (Z_to_bv 64 x) = Some b -> writable_at zsegs m x.
Proof. intros m x b H. unfold writable_at, wview. rewrite H. discriminate. Qed.
Lemma mbyte_some_raw : forall (m : word -> option byte) x b, m (Z_to_bv 64 x) = Some b -> mbyte zsegs m x = Some b.
Proof. intros m x b H. unfold mbyte. rewrite H. reflexivity. Qed.
Lemma fld_some : forall (m : word -> option byte) n a v i, (forall k, (k < Z.to_nat n)%nat -> mbyte zsegs m (a + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v (Z.to_nat n) k))) ->
  0 <= i < n -> exists b, mbyte zsegs m (a + i) = Some b.
Proof.
intros m n a v i H Hi. pose proof (H (Z.to_nat i) ltac:(lia)) as Q. rewrite Z2Nat.id in Q by lia. eexists. exact Q.
Qed.
Lemma adapter_shape : forall ss gs, y216_adapter_ok ss gs = true ->
  exists bc oc bF oF og bp op, sr_get (ss_regs ss) 10 = SOff bc oc /\ sr_get (ss_regs ss) 11 = SOff bF oF /\
    sr_get (ss_regs ss) 12 = SOff 0 og /\ sr_get (ss_regs ss) 13 = SOff bp op.
Proof.
intros ss gs H. unfold y216_adapter_ok in H.
destruct (sr_get (ss_regs ss) 10) eqn:R10; try discriminate; cbn [sv_ptr] in H;
destruct (sr_get (ss_regs ss) 11) eqn:R11; try discriminate; cbn [sv_ptr] in H;
destruct (sr_get (ss_regs ss) 12) eqn:R12; try discriminate; cbn [sv_ptr] in H;
destruct (sr_get (ss_regs ss) 13) eqn:R13; try discriminate; cbn [sv_ptr] in H; try discriminate.
all: destruct n1 as [|n1]; simpl in H; try discriminate.
eexists _, _, _, _, _, _, _. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity | reflexivity].
Qed.

(* the cells of the success pattern, concretely *)
Definition FRAMEC (f x : Z) : Prop := exists o n, In (o, n) (NativeWorld.Exp.ZERO12VRules.FRAME_W ++ [(276, 4)]) /\ f + o <= x < f + o + n.
Definition CELLS (c f g x : Z) : Prop :=
  AP <= x < AP + 8 \/ c + 140 <= x < c + 144 \/ g <= x < g + 4 \/ FRAMEC f x.
Lemma framec_rng : forall f x, FRAMEC f x -> f <= x < f + 424.
Proof.
intros f x (o & n & Hin & Hx). cbn in Hin.
repeat (destruct Hin as [Hin|Hin]; [injection Hin as <- <-; lia|]). destruct Hin.
Qed.
Lemma framec_w2 : forall c f x, GBfp_e2 (c, f) x -> FRAMEC f x \/ f + 120 <= x < f + 124 \/ c + 140 <= x < c + 144 \/
  AP <= x < AP + 8.
Proof.
intros c f x H. unfold GBfp_e2 in H. destruct H as [(o & n & Hin & Hx)|[H|H]].
- unfold FRAME_W2 in Hin. apply in_app_or in Hin as [Hin|[Hin|[Hin|[]]]].
  + left. exists o, n. split; [apply in_or_app; left; exact Hin | exact Hx].
  + injection Hin as <- <-. right; left. lia.
  + injection Hin as <- <-. left. exists 276, 4. split; [apply in_or_app; right; left; reflexivity | lia].
- right; right; left. exact H.
- right; right; right. unfold NativeWorld.ZERO12V.Codec.GetBuffer.GbHarness.ALLOC_PIXELS, NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Spec.ALLOC_PIXELS_G in *. exact H.
Qed.
Lemma cells_iff : forall E ss bc oc bF oF og c f g x,
  sr_get (ss_regs ss) 10 = SOff bc oc -> sr_get (ss_regs ss) 11 = SOff bF oF -> sr_get (ss_regs ss) 12 = SOff 0 og ->
  base_val E (Some bc) + oc = c -> base_val E (Some bF) + oF = f -> base_val E (Some 0%nat) + og = g ->
  (in_cells E (ok_cells ss) x <-> CELLS c f g x).
Proof.
intros E ss bc oc bF oF og c f g x R10 R11 R12 Ec Ef Eg. unfold ok_cells. rewrite R10, R11, R12. unfold in_cells, CELLS, FRAMEC.
assert (EAP : NativeWorld.Exp.ZERO12VRulesBase.ALLOC_PIXELS = AP) by (vm_compute; reflexivity).
split.
- intros (b & o & n & new & Hin & Hx). destruct Hin as [Hq|[Hq|[Hq|Hin]]].
  + injection Hq as Hq1 Hq2 Hq3 Hq4. subst b o n new. cbn [base_val] in Hx. left. rewrite <- EAP. lia.
  + injection Hq as Hq1 Hq2 Hq3 Hq4. subst b o n new. right. left. lia.
  + injection Hq as Hq1 Hq2 Hq3 Hq4. subst b o n new. right. right. left. lia.
  + apply in_map_iff in Hin as ([o0 n0] & Hq & Hin). injection Hq as Hq1 Hq2 Hq3 Hq4. subst b o n new.
    right. right. right. exists o0, n0. split; [exact Hin | lia].
- intros [Hx|[Hx|[Hx|(o & n & Hin & Hx)]]].
  + exists None, NativeWorld.Exp.ZERO12VRulesBase.ALLOC_PIXELS, 8, (@nil chunk). split; [left; reflexivity | cbn [base_val]; rewrite EAP; lia].
  + exists (Some bc), (oc + 140), 4, (@nil chunk). split; [right; left; reflexivity | lia].
  + exists (Some 0%nat), og, 4, (@nil chunk). split; [right; right; left; reflexivity | lia].
  + exists (Some bF), (oF + o), n, (@nil chunk). split; [right; right; right; apply in_map_iff; exists (o, n); split; [reflexivity | exact Hin] | lia].
Qed.
(* the frame bytes the success post describes: every byte of FRAME_W ++ [(276, 4)] is covered by a frame_post cell or
   the flags cell *)
Definition FPOFF : list (Z * Z) :=
  [(0, 8); (8, 8); (16, 8); (24, 8); (32, 8); (40, 8); (48, 8); (56, 8);
   (64, 4); (68, 4); (72, 4); (76, 4); (80, 4); (84, 4); (88, 4); (92, 4);
   (96, 8); (104, 4); (108, 4); (116, 4); (124, 8); (136, 8); (168, 8);
   (184, 8); (192, 8); (200, 8); (208, 8); (216, 8); (224, 8); (232, 8); (240, 8);
   (280, 4); (284, 4); (288, 4); (292, 4); (296, 4); (376, 8); (408, 8); (416, 4); (276, 4)].
Lemma fpoff_eq : forall f w ht x ad xs,
  map (fun t => let '(a, n, _) := t in (a - f, n)) (map (fun t => let '(o, n, v) := t in (f + o, n, v)) (frame_postP f w ht x ad xs)) ++ [(276, 4)] = FPOFF.
Proof. intros. cbn. repeat (rewrite Z.add_simpl_l). reflexivity. Qed.
Lemma fpoff_cover : forallb (fun t => let '(o, n) := t in forallb (fun j => existsb (fun u => let '(o', n') := u in (o' <=? o + Z.of_nat j) && (o + Z.of_nat j <? o' + n')) FPOFF)
  (seq 0 (Z.to_nat n))) (NativeWorld.Exp.ZERO12VRules.FRAME_W ++ [(276, 4)]) = true.
Proof. vm_compute. reflexivity. Qed.
Lemma mbyte_of_eq : forall (m m' : word -> option byte) a, m' (Z_to_bv 64 a) = m (Z_to_bv 64 a) ->
  mbyte zsegs m' a = mbyte zsegs m a /\ (writable_at zsegs m a <-> writable_at zsegs m' a).
Proof. intros m m' a H. split; [unfold mbyte; rewrite H; reflexivity|]. unfold writable_at, wview. rewrite H. tauto. Qed.
Lemma off_eq : forall a c t, c = a mod 2 ^ 64 -> 0 <= a + t < 2 ^ 64 -> 0 <= c + t < 2 ^ 64 -> a = c.
Proof. intros a c t -> H1 H2. pose proof (Z.div_mod a (2 ^ 64) ltac:(lia)) as D. pose proof (Z.mod_pos_bound a (2 ^ 64) ltac:(lia)). nia. Qed.
Definition blk_atH (h : hstate) (x n : Z) : Prop :=
  exists p s, In (p, s) (user_blocks (h_A h)) /\ ptr_addr (h_L h) p <= x /\ x + n <= ptr_addr (h_L h) p + s.

(* ================= helpers for the extension ================= *)
(* ZERO12VRules.val_atn: the low n bytes of the value found *)
Lemma val_atn_sound : forall E m rs b o n v, mem_ok zsegs E m rs -> val_atn rs b o n = Some v -> 0 < n ->
  forall i, 0 <= i < n -> mbyte zsegs m (base_val E b + o + i) = Some (byte_of_word (sv_denot E v) i).
Proof.
intros E m rs b o n v (_ & Hok & _) H Hn. induction rs as [|r t IH]; cbn [val_atn] in H; [discriminate|].
inversion Hok as [|? ? Hr Ht]; subst.
destruct (obase_eqb (r_base r) b) eqn:Hb; [|exact (IH Ht H)].
destruct (List.find (is_valn o n) (r_chunks r)) as [c|] eqn:Hf; [|exact (IH Ht H)].
apply find_some in Hf as [Hin Hc]. injection H as <-.
apply obase_eqb_eq in Hb. destruct Hr as (_ & _ & _ & Hch). rewrite Forall_forall in Hch.
unfold is_valn in Hc. apply orb_prop in Hc as [Hc|Hc].
- apply andb_prop in Hc as [Ho Hw]. apply Z.eqb_eq in Ho.
  destruct (c_val c) as [w' v'| l | |] eqn:Hcv; try discriminate.
  apply andb_prop in Hw as [Hw1 Hw2]. apply Z.leb_le in Hw1.
  intros i Hi. destruct (Hch c Hin i ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-. unfold NativeWorld.Exp.ZERO12VRulesBase.val_of. rewrite Hcv. rewrite Hb, Ho in B2. exact B2.
- destruct (c_val c) as [| l | |] eqn:Hcv; try discriminate.
  apply andb_prop in Hc as [Ho1 Ho2]. apply Z.leb_le in Ho1, Ho2.
  intros i Hi. destruct (Hch c Hin (o + i - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-. unfold NativeWorld.Exp.ZERO12VRulesBase.val_of. rewrite Hcv.
  rewrite Hb in B2. replace (base_val E b + c_off c + (o + i - c_off c)) with (base_val E b + o + i) in B2 by lia. rewrite B2.
  f_equal. unfold byte_of_word. replace (bv_unsigned (sv_denot E (SLit 0))) with 0 by (rewrite u_den; reflexivity).
  rewrite Z.shiftr_0_l. reflexivity.
Qed.
Lemma val_atn_atoms : forall k rs b o n v, mem_atoms_lt k rs = true -> val_atn rs b o n = Some v -> sv_atoms_lt k v = true.
Proof.
intros k rs b o n v H Hv. induction rs as [|r t IH]; cbn [val_atn] in Hv; [discriminate|].
cbn [mem_atoms_lt forallb] in H. apply andb_prop in H as [Hr Ht].
destruct (obase_eqb (r_base r) b); [|exact (IH Ht Hv)].
destruct (List.find (is_valn o n) (r_chunks r)) as [c|] eqn:Hf; [|exact (IH Ht Hv)].
apply find_some in Hf as [Hin _]. injection Hv as <-. unfold region_atoms_lt in Hr. apply andb_prop in Hr as [_ Hr].
rewrite forallb_forall in Hr. specialize (Hr c Hin). unfold NativeWorld.Exp.ZERO12VRulesBase.val_of.
destruct (c_val c); cbn in Hr |- *; auto.
Qed.
(* a byte of a word against the little-endian bytes of a value it agrees with *)
Lemma bow_eq : forall (W : word) val n k, (n = 4 \/ n = 8)%nat -> (k < n)%nat ->
  bv_unsigned W mod 2 ^ (8 * Z.of_nat n) = val mod 2 ^ (8 * Z.of_nat n) ->
  byte_of_word W (Z.of_nat k) = Z_to_bv 8 (le_byte val n k).
Proof.
intros W val n k Hn Hk H. destruct Hn as [->| ->].
- rewrite <- le_byte_of_word by lia. rewrite <- le_byte_48 by lia. unfold le_byte in *. rewrite H. reflexivity.
- rewrite <- le_byte_of_word by lia. unfold le_byte in *. rewrite H. reflexivity.
Qed.
Lemma chunk_bytes : forall E m base off n v, (forall i, 0 <= i < Z.of_nat n -> mbyte zsegs m (base + off + i) = Some (byte_of_word (sv_denot E v) i)) ->
  chunk_ok zsegs E m base (mkChunk off (CVal (N.of_nat n) v)).
Proof.
intros E m base off n v H i Hi. unfold c_len in Hi. cbn [c_val cv_len c_off] in Hi |- *. rewrite nat_N_Z in Hi.
exists (byte_of_word (sv_denot E v) i). split; [reflexivity | exact (H i Hi)].
Qed.
Lemma all_disjoint_app : forall E r l1 l2, all_disjoint E r (l1 ++ l2) <-> all_disjoint E r l1 /\ all_disjoint E r l2.
Proof. intros E r l1 l2. induction l1 as [|x t IH]; cbn; [tauto|]. rewrite IH. tauto. Qed.
Lemma all_disjoint_of : forall E r l, (forall r', In r' l -> extent_disjoint E r r') -> all_disjoint E r l.
Proof. intros E r l. induction l as [|x t IH]; intros H; cbn; [exact I|]. split; [apply H; left; reflexivity | apply IH; intros; apply H; right; assumption]. Qed.
Lemma mem_ok_app : forall E m l1 l2, mem_ok zsegs E m l1 -> mem_ok zsegs E m l2 ->
  (forall r1 r2, In r1 l1 -> In r2 l2 -> extent_disjoint E r1 r2) -> mem_ok zsegs E m (l1 ++ l2).
Proof.
intros E m l1 l2 (W1 & O1 & P1) (W2 & O2 & P2) D. split; [|split].
- rewrite NativeWorld.Exp.ReaW0f.regions_wf_app, W1, W2. reflexivity.
- apply Forall_app. split; assumption.
- clear W1 O1 W2 O2. induction l1 as [|x t IH]; cbn [app]; [exact P2|]. cbn [pairwise_disjoint] in P1 |- *. destruct P1 as [Px Pt].
  split.
  + apply all_disjoint_app. split; [exact Px|]. apply all_disjoint_of. intros r' Hr'. apply D; [left; reflexivity | exact Hr'].
  + apply IH; [exact Pt|]. intros r1 r2 H1 H2. apply D; [right; exact H1 | exact H2].
Qed.
Fixpoint atoms_ok_app_l (E : env) (l1 l2 : list (nat * afact)) {struct l1} : atoms_ok E l1 -> atoms_ok E l2 -> atoms_ok E (l1 ++ l2).
Proof. destruct l1 as [|[n f] t]; cbn; [intros _ H; exact H|]. intros [H1 H2] H3. exact (conj H1 (atoms_ok_app_l E t l2 H2 H3)). Defined.
Lemma nodup_fst_uniq : forall {X Y : Type} (l : list (X * Y)) x y1 y2, NoDup (map fst l) -> In (x, y1) l -> In (x, y2) l -> y1 = y2.
Proof.
intros X Y l. induction l as [|[a b] t IH]; intros x y1 y2 Hn H1 H2; [destruct H1|].
cbn [map] in Hn. inversion Hn as [|? ? Hna Hnt]; subst.
destruct H1 as [E1|H1]; destruct H2 as [E2|H2].
- congruence.
- injection E1 as <- <-. exfalso. apply Hna. apply list_elem_of_In. apply in_map_iff. exists (a, y2). split; [reflexivity | exact H2].
- injection E2 as <- <-. exfalso. apply Hna. apply list_elem_of_In. apply in_map_iff. exists (a, y1). split; [reflexivity | exact H1].
- exact (IH x y1 y2 Hnt H1 H2).
Qed.
Lemma skel_sep : forall G blks rs rs', skeleton rs = skeleton rs' ->
  block_sep_check (@NativeWorld.YH02.src0_msyms native_image_ctx) G blks rs = block_sep_check (@NativeWorld.YH02.src0_msyms native_image_ctx) G blks rs'.
Proof.
intros G blks rs. induction rs as [|r t IH]; intros [|r' t'] H; unfold skeleton in H; cbn [map] in H; try discriminate; [reflexivity|].
pose proof (f_equal (@List.tl _) H) as Ht. pose proof (f_equal (@List.hd_error _) H) as Hr. cbn [List.tl List.hd_error] in Ht, Hr.
pose proof (IH t' Ht) as IHt. unfold block_sep_check in *. cbn [forallb]. rewrite IHt. f_equal.
assert (E1 : r_base r = r_base r') by (unfold skel in Hr; congruence).
assert (E2 : r_lo r = r_lo r') by (unfold skel in Hr; congruence).
assert (E3 : r_hi r = r_hi r') by (unfold skel in Hr; congruence).
rewrite E1, E2, E3. reflexivity.
Qed.


Section hs. Context {rc : RunCeil}.
(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/Y216/TdecBridge.v lines 123-133 ---- *)
Lemma GBok_eP_hsame : forall h cf hg h' x g, alloc_ceiling <= g ->
  hsame (fun y => g <= y < g + 4 \/ planes x y) hg h' -> GBok_eP h cf hg x -> GBok_eP h cf h' x.
Proof.
intros h [c f] hg h' x g Hg (L & A & _ & M) (P & sz & xs & w & ht & Hw & Hh & C0 & C1 & Hb & Hs & E0 & E1 & E2 & Hc & Hsafe).
exists P, sz, xs, w, ht. rewrite L, A. split; [exact Hw|]. split; [exact Hh|]. split; [exact C0|]. split; [exact C1|].
split; [exact Hb|]. split; [exact Hs|]. split; [exact E0|]. split; [exact E1|]. split; [exact E2|]. split; [|exact Hsafe].
unfold cells_at, cells_safe in *. rewrite Forall_forall in Hc, Hsafe |- *. intros [[a n] v] Hin.
destruct (Hsafe _ Hin) as (Ha & Hn & Hn0 & Hp). intros k Hk. pose proof YM05.alloc_ceiling_val as ACV.
rewrite (proj1 (M (a + Z.of_nat k) ltac:(lia) ltac:(intros [Q|Q]; [lia | exact (Hp (Z.of_nat k) ltac:(lia) Q)]))).
exact (Hc _ Hin k Hk).
Qed.
End hs.
(* CMvRule.stores_okh (copied verbatim) *)
Lemma stores_okh : forall E m b l H rs rs', mem_okh E m H rs -> stores rs b l = Some rs' ->
  Forall (fun t : Z * msize * sv => let '(o, sz, v) := t in
            chunk_ok zsegs E m (base_val E b) (mkChunk o (CVal (N.of_nat (nbytes sz)) v))) l ->
  mem_okh E m (fun x => H x /\ Forall (fun t : Z * msize * sv => let '(o, sz, _) := t in
                 ~ (base_val E b + o <= x < base_val E b + o + Z.of_nat (nbytes sz))) l) rs' /\
  skeleton rs' = skeleton rs.
Proof.
intros E m b l. induction l as [|[[o sz] v] t IH]; intros H rs rs' HM Hs Hc; cbn [stores] in Hs.
- injection Hs as <-. split; [|reflexivity]. apply (mem_okh_mono E m H); [|exact HM]. intros x Hx. split; [exact Hx | constructor].
- destruct (sstore rs b o sz v) as [rs1|] eqn:Hs1; [|discriminate]. apply Forall_cons_iff in Hc as [Hc1 Hc2].
  pose proof (sstore_okh E m H rs b o sz v rs1 HM Hs1 Hc1) as HM1.
  destruct (IH _ rs1 rs' HM1 Hs Hc2) as (HM' & Sk). split.
  + eapply mem_okh_mono; [|exact HM']. intros x ((Hx & Hw) & Hf). split; [exact Hx|]. constructor; [exact Hw | exact Hf].
  + rewrite Sk. unfold sstore in Hs1. exact (store_region_skeleton _ _ _ _ _ _ Hs1).
Qed.
(* ---- CDecExtH.v body (CLJR installed text, substituted by scripts/lift.py) ---- *)

(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/Link/Dec4Ext.v lines 258-535 ---- *)
Definition ext_env (E1 : env) (K : nat) (vals : nat -> Z) : env :=
  mkEnv (fun n => if Nat.ltb n K then ew E1 n else Z_to_bv 64 (vals (n - K)%nat)) (ed E1).
Lemma ext_agree : forall E1 K vals, env_agree K E1 (ext_env E1 K vals).
Proof.
intros E1 K vals. split; [|reflexivity]. intros n Hn. cbn [ew ext_env].
replace (Nat.ltb n K) with true by (symmetry; apply Nat.ltb_lt; exact Hn). reflexivity.
Qed.
Lemma ext_new : forall E1 K vals j, ew (ext_env E1 K vals) (K + j) = Z_to_bv 64 (vals j).
Proof.
intros E1 K vals j. cbn [ew ext_env]. replace (Nat.ltb (K + j) K) with false by (symmetry; apply Nat.ltb_ge; lia).
replace (K + j - K)%nat with j by lia. reflexivity.
Qed.
Lemma ext_newu : forall E1 K vals j, 0 <= vals j < 2 ^ 64 -> bv_unsigned (ew (ext_env E1 K vals) (K + j)) = vals j.
Proof. intros E1 K vals j H. rewrite ext_new. exact (bv_rt _ H). Qed.

(* ================= chunks from fields ================= *)
Lemma cell_chunk : forall E m base off n v V, (n = 4 \/ n = 8)%nat ->
  (forall k, (k < n)%nat -> mbyte zsegs m (base + off + Z.of_nat k) = Some (Z_to_bv 8 (le_byte V n k))) ->
  bv_unsigned (sv_denot E v) mod 2 ^ (8 * Z.of_nat n) = V mod 2 ^ (8 * Z.of_nat n) ->
  chunk_ok zsegs E m base (mkChunk off (CVal (N.of_nat n) v)).
Proof.
intros E m base off n v V Hn F HV i Hi. unfold c_len in Hi. cbn [c_val cv_len c_off] in Hi |- *. rewrite nat_N_Z in Hi.
exists (byte_of_word (sv_denot E v) i). split; [reflexivity|].
replace (base + off + i) with (base + off + Z.of_nat (Z.to_nat i)) by lia. rewrite (F (Z.to_nat i) ltac:(lia)).
f_equal. rewrite <- (Z2Nat.id i) at 2 by lia. symmetry. apply (bow_eq _ V n (Z.to_nat i) Hn ltac:(lia) HV).
Qed.
Lemma zero_chunk : forall E m base off n,
  (forall i, 0 <= i < n -> mbyte zsegs m (base + off + i) = Some (Z_to_bv 8 0)) ->
  chunk_ok zsegs E m base (mkChunk off (CZero n)).
Proof.
intros E m base off n F i Hi. unfold c_len in Hi. cbn [c_val cv_len c_off] in Hi |- *.
exists (Z_to_bv 8 0). split; [reflexivity | exact (F i Hi)].
Qed.
(* ================= the ten new block addresses are pairwise distinct =================
   ad 0..2: the data blocks, each the start of its (nonempty) plane, the planes pairwise disjoint; ad 3..9: the other
   blocks, whose starts are no plane byte; for 3 <= i < 9 the first word of block i holds ad (i - 3) (AVBuffer -> data,
   AVBufferRef -> AVBuffer), the refstruct block's first word holds 1. *)
Section dist.
Variables (ad : nat -> Z) (pl : nat -> Z -> Prop).
Hypothesis H0 : forall i, (i < 3)%nat -> pl i (ad i).
Hypothesis Hdj : forall i j y, (i < 3)%nat -> (j < 3)%nat -> i <> j -> pl i y -> pl j y -> False.
Hypothesis Hnp : forall i j, (3 <= i < 10)%nat -> (j < 3)%nat -> ~ pl j (ad i).
Hypothesis Hfc : forall i j, (3 <= i < 9)%nat -> (3 <= j < 9)%nat -> ad i = ad j -> ad (i - 3)%nat = ad (j - 3)%nat.
Hypothesis Hf9 : forall j, (3 <= j < 9)%nat -> ad 9%nat = ad j -> False.
Lemma dist3 : forall i j, (i < 3)%nat -> (j < 3)%nat -> ad i = ad j -> i = j.
Proof.
intros i j Hi Hj E. destruct (Nat.eq_dec i j) as [|Hne]; [assumption|]. exfalso.
apply (Hdj i j (ad i) Hi Hj Hne (H0 i Hi)). rewrite E. exact (H0 j Hj).
Qed.
Lemma dist_lo_hi : forall i j, (i < 3)%nat -> (3 <= j < 10)%nat -> ad i = ad j -> False.
Proof. intros i j Hi Hj E. apply (Hnp j i Hj Hi). rewrite <- E. exact (H0 i Hi). Qed.
Lemma dist6 : forall i j, (i < 6)%nat -> (j < 6)%nat -> ad i = ad j -> i = j.
Proof.
intros i j Hi Hj E.
destruct (Nat.lt_ge_cases i 3) as [Ki|Ki]; destruct (Nat.lt_ge_cases j 3) as [Kj|Kj].
- exact (dist3 i j Ki Kj E).
- exfalso. exact (dist_lo_hi i j Ki ltac:(lia) E).
- exfalso. exact (dist_lo_hi j i Kj ltac:(lia) (eq_sym E)).
- pose proof (dist3 (i - 3) (j - 3) ltac:(lia) ltac:(lia) (Hfc i j ltac:(lia) ltac:(lia) E)). lia.
Qed.
Lemma dist9 : forall i j, (i < 9)%nat -> (j < 9)%nat -> ad i = ad j -> i = j.
Proof.
intros i j Hi Hj E.
destruct (Nat.lt_ge_cases i 3) as [Ki|Ki]; destruct (Nat.lt_ge_cases j 3) as [Kj|Kj].
- exact (dist3 i j Ki Kj E).
- exfalso. exact (dist_lo_hi i j Ki ltac:(lia) E).
- exfalso. exact (dist_lo_hi j i Kj ltac:(lia) (eq_sym E)).
- pose proof (dist6 (i - 3) (j - 3) ltac:(lia) ltac:(lia) (Hfc i j ltac:(lia) ltac:(lia) E)). lia.
Qed.
Lemma dist10 : forall i j, (i < 10)%nat -> (j < 10)%nat -> ad i = ad j -> i = j.
Proof.
intros i j Hi Hj E.
destruct (Nat.eq_dec i 9) as [->|Ni]; destruct (Nat.eq_dec j 9) as [->|Nj]; [reflexivity | | |].
- exfalso. destruct (Nat.lt_ge_cases j 3) as [Kj|Kj]; [exact (dist_lo_hi j 9 Kj ltac:(lia) (eq_sym E)) | exact (Hf9 j ltac:(lia) E)].
- exfalso. destruct (Nat.lt_ge_cases i 3) as [Ki|Ki]; [exact (dist_lo_hi i 9 Ki ltac:(lia) E) | exact (Hf9 i ltac:(lia) (eq_sym E))].
- exact (dist9 i j ltac:(lia) ltac:(lia) E).
Qed.
End dist.

(* the values of the 28 new atoms, by offset from k + KSTEP *)
Definition vals10 (ad szs : nat -> Z) (x : Y216Spec.gbx) (xs2 w ht : Z) (j : nat) : Z :=
  match j with
  | 0%nat => ad 0%nat | 1%nat => ad 1%nat | 2%nat => ad 2%nat | 3%nat => szs 0%nat | 4%nat => szs 1%nat | 5%nat => szs 2%nat
  | 6%nat => gl0 x | 7%nat => gl1 x | 8%nat => gl2 x | 9%nat => ad 3%nat | 10%nat => ad 4%nat | 11%nat => ad 5%nat
  | 12%nat => ad 6%nat | 13%nat => ad 7%nat | 14%nat => ad 8%nat | 15%nat => ad 9%nat
  | 18%nat => xs2 | 19%nat => w | 20%nat => ht | _ => 0 end.
Definition bix (i : nat) : nat :=
  match i with 0%nat => 0 | 1%nat => 1 | 2%nat => 2 | 3%nat => 9 | 4%nat => 10 | 5%nat => 11 | 6%nat => 12 | 7%nat => 13 | 8%nat => 14 | _ => 15 end.
Lemma soff_u : forall E n o, bv_unsigned (sv_denot E (SOff n o)) = (bv_unsigned (ew E n) + o) mod 2 ^ 64.
Proof. intros. cbn [sv_denot]. rewrite Z_to_bv_unsigned. reflexivity. Qed.
Lemma slit_u : forall E z, bv_unsigned (sv_denot E (SLit z)) = z mod 2 ^ 64.
Proof. intros. cbn [sv_denot]. rewrite Z_to_bv_unsigned. reflexivity. Qed.

Lemma nodup_fst_uniqL : forall {X Y : Type} (l : list (X * Y)) x y1 y2, List.NoDup (map fst l) -> In (x, y1) l -> In (x, y2) l -> y1 = y2.
Proof.
intros X Y l. induction l as [|[a b] t IH]; intros x y1 y2 Hn H1 H2; [destruct H1|].
cbn [map] in Hn. inversion Hn as [|? ? Hna Hnt]; subst.
destruct H1 as [E1|H1]; destruct H2 as [E2|H2].
- congruence.
- injection E1 as <- <-. exfalso. apply Hna. apply in_map_iff. exists (a, y2). split; [reflexivity | exact H2].
- injection E2 as <- <-. exfalso. apply Hna. apply in_map_iff. exists (a, y1). split; [reflexivity | exact H1].
- exact (IH x y1 y2 Hnt H1 H2).
Qed.

(* ================= arithmetic helpers ================= *)
Lemma mod64_32 : forall a, (a mod 2 ^ 64) mod 2 ^ 32 = a mod 2 ^ 32.
Proof. intros a. symmetry. apply Znumtheory.Zmod_div_mod; [lia | lia | exists (2 ^ 32); reflexivity]. Qed.
Lemma land4_mod : forall a b, a mod 2 ^ 32 = b mod 2 ^ 32 -> Z.land a 4 = Z.land b 4.
Proof.
intros a b H. assert (K : forall x, Z.land x 4 = Z.land (x mod 2 ^ 32) 4).
{ intros x. rewrite <- (Z.land_ones x 32) by lia. rewrite <- Z.land_assoc. f_equal. }
rewrite (K a), (K b), H. reflexivity.
Qed.
Lemma lor4_mod : forall a b, a mod 2 ^ 32 = b mod 2 ^ 32 -> (Z.lor a 4) mod 2 ^ 32 = (Z.lor b 4) mod 2 ^ 32.
Proof.
intros a b H. rewrite <- !(Z.land_ones _ 32) by lia. rewrite !Z.land_lor_distr_l. rewrite !Z.land_ones by lia. rewrite H. reflexivity.
Qed.
Lemma land4_ne : forall a, Z.land a 4 <> 0 -> Z.land a 4 = 4.
Proof.
intros a H. apply Z.bits_inj'. intros n Hn. rewrite Z.land_spec.
destruct (Z.eq_dec n 2) as [->|Hn2].
- destruct (Z.testbit a 2) eqn:T; [reflexivity|]. exfalso. apply H. apply Z.bits_inj'. intros m Hm. rewrite Z.land_spec, Z.bits_0.
  destruct (Z.eq_dec m 2) as [->|Hm2]; [rewrite T; reflexivity|]. replace (Z.testbit 4 m) with false; [apply andb_false_r|].
  symmetry. change 4 with (2 ^ 2). rewrite Z.pow2_bits_eqb by lia. apply Z.eqb_neq. lia.
- change 4 with (2 ^ 2). rewrite Z.pow2_bits_eqb by lia. replace (2 =? n) with false by (symmetry; apply Z.eqb_neq; lia). apply andb_false_r.
Qed.
Lemma mb_wrap : forall (m : word -> option byte) B0 o X t, X mod 2 ^ 64 = (B0 + o) mod 2 ^ 64 ->
  mbyte zsegs m (B0 + o + t) = mbyte zsegs m (X + t).
Proof. intros m B0 o X t H. apply mbyte_wrap. rewrite Z.add_mod, <- H, <- Z.add_mod by lia. reflexivity. Qed.
Lemma skel_in : forall rs rs' r, skeleton rs = skeleton rs' -> In r rs -> exists r', In r' rs' /\ skel r = skel r'.
Proof.
intros rs. induction rs as [|a t IH]; intros [|a' t'] r H Hr; unfold skeleton in H; cbn [map] in H; try discriminate; [destruct Hr|].
assert (Ha : skel a = skel a') by (exact (f_equal (fun l => List.hd (skel a) l) H)).
assert (Ht : map skel t = map skel t') by (exact (f_equal (@List.tl _) H)). destruct Hr as [<-|Hr].
- exists a'. split; [left; reflexivity | exact Ha].
- destruct (IH t' r Ht Hr) as (r' & H1 & H2). exists r'. split; [right; exact H1 | exact H2].
Qed.
Lemma forall2_in : forall {X Y : Type} (R : X -> Y -> Prop) l1 l2 x, Forall2 R l1 l2 -> In x l1 -> exists y, In y l2 /\ R x y.
Proof.
intros X Y R l1 l2 x H. induction H as [|a b t1 t2 Hab Ht IH]; intros Hx; [destruct Hx|].
destruct Hx as [<-|Hx]; [exists b; split; [left; reflexivity | exact Hab]|].
destruct (IH Hx) as (y & Hy & Ry). exists y. split; [right; exact Hy | exact Ry].
Qed.

Lemma val_at_atoms : forall k rs b o v, mem_atoms_lt k rs = true -> val_at rs b o = Some v -> sv_atoms_lt k v = true.
Proof.
intros k rs b o v H Hv. induction rs as [|r t IH]; cbn [val_at] in Hv; [discriminate|].
cbn [mem_atoms_lt forallb] in H. apply andb_prop in H as [Hr Ht].
destruct (obase_eqb (r_base r) b); [|exact (IH Ht Hv)].
destruct (List.find (is_val o) (r_chunks r)) as [c|] eqn:Hf; [|exact (IH Ht Hv)].
apply find_some in Hf as [Hin _]. injection Hv as <-. unfold region_atoms_lt in Hr. apply andb_prop in Hr as [_ Hr].
rewrite forallb_forall in Hr. specialize (Hr c Hin). unfold NativeWorld.Exp.ZERO12VRulesBase.val_of.
destruct (c_val c); cbn in Hr |- *; auto.
Qed.
Lemma fldw8 : forall m a a' v, a mod 2 ^ 64 = a' mod 2 ^ 64 -> fld8 m a v -> fld8 m a' v.
Proof.
intros m a a' v H F kk Hk. rewrite <- (F kk Hk). apply mbyte_wrap. rewrite Z.add_mod, <- H, <- Z.add_mod by lia. reflexivity.
Qed.
Lemma fldw4 : forall m a a' v, a mod 2 ^ 64 = a' mod 2 ^ 64 -> fld4 m a v -> fld4 m a' v.
Proof.
intros m a a' v H F kk Hk. rewrite <- (F kk Hk). apply mbyte_wrap. rewrite Z.add_mod, <- H, <- Z.add_mod by lia. reflexivity.
Qed.
Lemma or4_u : forall E a, bv_unsigned (sv_denot E (SAlu Instr.ALU_OR a (SLit 4))) = Z.lor (bv_unsigned (sv_denot E a)) 4.
Proof. intros E a. cbn [sv_denot]. rewrite ProofKit.Reusable.YO0c.alu64_or. reflexivity. Qed.

(* ================= pattern helpers ================= *)
Lemma in_wrange_skel : forall E rs rs' x, skeleton rs = skeleton rs' -> in_wrange E rs x -> in_wrange E rs' x.
Proof.
intros E rs. induction rs as [|r t IH]; intros [|r' t'] x H (q & Hq & Hx); unfold skeleton in H; cbn [map] in H; try discriminate; [destruct Hq|].
unfold skel in H. injection H as E1 E2 E3 E4 E5 Ht. destruct Hq as [<-|Hq].
- exists r'. split; [left; reflexivity|]. rewrite <- E1, <- E4, <- E5. exact Hx.
- destruct (IH t' x Ht (ex_intro _ q (conj Hq Hx))) as (q' & Hq' & Hx'). exists q'. split; [right; exact Hq' | exact Hx'].
Qed.
Lemma in_wrange_agree : forall k E E' rs x, env_agree k E E' -> mem_atoms_lt k rs = true -> in_wrange E' rs x -> in_wrange E rs x.
Proof.
intros k E E' rs x HA H (r & Hr & Hx). exists r. split; [exact Hr|].
unfold mem_atoms_lt in H. rewrite forallb_forall in H. pose proof (H r Hr) as Q. unfold region_atoms_lt in Q.
apply andb_prop in Q as [Q _]. rewrite (base_val_agree k E E' (r_base r) HA Q) in Hx. exact Hx.
Qed.
(* the three stores of the success pattern *)
Lemma fin_ok : forall E m P1 bg og bF l bc oc m2 m3 m4,
  mem_ok zsegs E m P1 -> sstore P1 bg og SZ4 (SLit 1) = Some m2 -> stores m2 bF l = Some m3 ->
  sstore m3 bc (oc + 140) SZ4 (SLit FMT) = Some m4 ->
  chunk_ok zsegs E m (base_val E bg) (mkChunk og (CVal 4 (SLit 1))) ->
  Forall (fun t : Z * msize * sv => let '(o, sz, v) := t in
            chunk_ok zsegs E m (base_val E bF) (mkChunk o (CVal (N.of_nat (nbytes sz)) v))) l ->
  chunk_ok zsegs E m (base_val E bc) (mkChunk (oc + 140) (CVal 4 (SLit FMT))) ->
  mem_ok zsegs E m m4 /\ skeleton m4 = skeleton P1.
Proof.
intros E m P1 bg og bF l bc oc m2 m3 m4 HM S2 S3 S4 C2 C3 C4.
pose proof (sstore_okh E m (fun _ => False) P1 bg og SZ4 (SLit 1) m2 (mem_ok_h _ _ _ _ HM) S2 C2) as M2.
destruct (stores_okh E m bF l _ m2 m3 M2 S3 C3) as (M3 & K3).
pose proof (sstore_okh E m _ m3 bc (oc + 140) SZ4 (SLit FMT) m4 M3 S4 C4) as M4.
split.
- apply (mem_okh_ok E m _ m4 M4). intros x (((F & _) & _) & _). exact F.
- unfold sstore in S2, S4. rewrite (store_region_skeleton _ _ _ _ _ _ S4), K3. exact (store_region_skeleton _ _ _ _ _ _ S2).
Qed.
(* the offsets of frame_post lie in the frame *)
Lemma fp_rng : forall f w ht x ad xs o n V, In (o, n, V) (frame_postP f w ht x ad xs) ->
  0 <= o /\ o + n <= 424 /\ (n = 4 \/ n = 8).
Proof.
intros f w ht x ad xs o n V H. unfold frame_postP in H.
repeat (destruct H as [H|H]; [apply pair_equal_spec in H as [H H3]; apply pair_equal_spec in H as [H1 H2]; subst; lia|]). destruct H.
Qed.

Section m. Context {rc : RunCeil}.
Local Notation API := (TAPI rc) (only parsing).
Local Notation AXr := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) (only parsing).
Let MR := aa_MR API.
Let LAWS := aa_laws API.

(* regions lying in distinct live blocks are pairwise disjoint *)
Lemma pd_blocks : forall E L A m md rs, MR L A m md ->
  Forall (fun r => exists p s, In (p, s) (user_blocks A) /\ ptr_addr L p = base_val E (r_base r) /\ 0 <= r_lo r /\ r_hi r <= s) rs ->
  NoDup (map (fun r => base_val E (r_base r)) rs) ->
  pairwise_disjoint E rs.
Proof.
intros E L A m md rs HMR. pose proof (mr_blocks_disjoint B MR LAWS L A m md HMR) as HD. unfold blocks in HD.
induction rs as [|r t IH]; intros HF HN; cbn [pairwise_disjoint]; [exact I|].
apply Forall_cons_iff in HF as [Hr Ht]. cbn [map] in HN. inversion HN as [|? ? Hn Hnt]; subst.
split; [|exact (IH Ht Hnt)].
apply all_disjoint_of. intros r' Hr'. rewrite Forall_forall in Ht.
destruct Hr as (p & s & Hp & Hpa & Hlo & Hhi). destruct (Ht r' Hr') as (p' & s' & Hp' & Hpa' & Hlo' & Hhi').
assert (Hne : base_val E (r_base r) <> base_val E (r_base r')).
{ intros X. apply Hn. apply list_elem_of_In. rewrite X. exact (in_map (fun r0 => base_val E (r_base r0)) _ _ Hr'). }
assert (Hpn : p <> p') by (intros X; subst p'; apply Hne; rewrite <- Hpa, <- Hpa'; reflexivity).
destruct (pairwise_map_two ranges_disjoint (fun b => (ptr_addr L (fst b), snd b)) _ (p, s) (p', s') HD Hp Hp'
  ltac:(intros X; injection X as X _; exact (Hpn X))) as [D|D]; unfold ranges_disjoint in D; cbn [fst snd] in D;
  unfold extent_disjoint; lia.
Qed.

(* an old pattern region (block_sep_check) is apart from a live block that is not one of the ghost blocks *)
Lemma sep_new : forall E G blks r L' A' m' md' p sz,
  MR L' A' m' md' -> In (p, sz) (user_blocks A') ->
  stack_anchored E G -> block_sep_check B G blks [r] = true ->
  (forall kk sz', In (kk, sz') blks -> exists q s', In (q, s') (user_blocks A') /\ ptr_addr L' q = bv_unsigned (ew E kk) /\
     q <> p /\ sz' <= s') ->
  forall lo hi, 0 <= lo -> hi <= sz -> lo < hi ->
  ptr_addr L' p + hi <= base_val E (r_base r) + r_lo r \/ base_val E (r_base r) + r_hi r <= ptr_addr L' p + lo.
Proof.
intros E G blks r L' A' m' md' p sz HMR Hin HSA Hsep Hblks lo hi Hlo Hhi Hlh.
pose proof (mr_blocks B MR LAWS L' A' m' md' p sz 0 HMR Hin ltac:(lia)) as (_ & Hp1 & Hp2 & _).
unfold block_sep_check in Hsep. cbn [forallb] in Hsep. rewrite andb_true_r in Hsep.
destruct (r_base r) as [kk|] eqn:Hb; cbn [base_val].
- destruct (blk_size blks kk) as [sz'|] eqn:Hbs.
  + apply andb_prop in Hsep as [H1 H2]. apply Z.leb_le in H1. apply Z.leb_le in H2.
    destruct (Hblks kk sz' (blk_size_In _ _ _ Hbs)) as (q & s' & Hq & Hqa & Hqp & Hle).
    pose proof (mr_blocks_disjoint B MR LAWS L' A' m' md' HMR) as HD. unfold blocks in HD.
    destruct (pairwise_map_two ranges_disjoint (fun b => (ptr_addr L' (fst b), snd b)) _ (p, sz) (q, s') HD Hin Hq
      ltac:(intros X; injection X as X _; exact (Hqp (eq_sym X)))) as [D|D]; unfold ranges_disjoint in D; cbn [fst snd] in D;
      rewrite <- Hqa; lia.
  + destruct (anch_lo G kk) as [K|] eqn:HK; [|discriminate]. apply Z.leb_le in Hsep.
    pose proof (stack_anchored_sound E G kk K HSA HK). lia.
- apply andb_prop in Hsep as [Hnz H]. apply Z.ltb_lt in Hnz.
  apply existsb_exists in H as (sg & Hsg & H). apply andb_prop in H as [H1 H2]. apply Z.leb_le in H1. apply Z.leb_le in H2.
  destruct (Z_le_dec (ptr_addr L' p + hi) (0 + r_lo r)) as [|C1]; [left; lia|].
  destruct (Z_le_dec (0 + r_hi r) (ptr_addr L' p + lo)) as [|C2]; [right; lia|].
  exfalso. assert (Hne : ms_segs B <> []).
  { intros X. rewrite X in Hsg. cbn in Hsg. exact Hsg. }
  destruct (Z_le_dec (r_lo r) (ptr_addr L' p + lo)) as [C3|C3].
  + apply (ax_blocks_img AXr L' A' m' md' p sz lo HMR Hin ltac:(lia)).
    split; [exact Hne|]. exists sg. split; [exact Hsg | lia].
  + apply (ax_blocks_img AXr L' A' m' md' p sz (r_lo r - ptr_addr L' p) HMR Hin ltac:(lia)).
    split; [exact Hne|]. exists sg. split; [exact Hsg | lia].
Qed.
(* a region spanning (a prefix of) a live block, with its chunks, is a fitting region *)
Lemma blk_region_ok : forall E L A m md n p s s' cs, MR L A m md -> In (p, s') (user_blocks A) ->
  ptr_addr L p = bv_unsigned (ew E n) -> 0 <= s <= s' ->
  Forall (chunk_ok zsegs E m (bv_unsigned (ew E n))) cs ->
  region_ok zsegs E m (YP09.mkRegion (Some n) 0 s 0 s cs).
Proof.
intros E L A m md n p s s' cs HMR Hin Hpa Hs Hcs. unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks base_val].
pose proof (mr_blocks_range B MR LAWS L A m md p s' HMR Hin) as (R1 & R2). pose proof YM05.alloc_ceiling_val as ACV.
split; [lia|]. split; [lia|]. split; [|exact Hcs].
intros o Ho. destruct (mr_blocks B MR LAWS L A m md p s' o HMR Hin ltac:(lia)) as ((b & Hb) & _). rewrite <- Hpa.
exact (wr_some _ _ _ Hb).
Qed.
End m.
(* ---- PrecutFacts.v body (CLJR installed text, substituted by scripts/lift.py) ---- *)
(* ================= PrecutFacts (runs/cljr-ck, 2026-11-24): the K1 pre-cut keeps the pattern theorem =================
   precut_ok / precut_skel: cutting the call memory's chunks at cell bounds (CRulesCK.precut, i.e. YP09.cut_chunks on
   the regions of each cell's base) keeps mem_ok and the regions' skeleton (every piece is a sub-chunk of an original
   chunk: WinPat.cut_sub / sub_okh).  patsK_ok: PatFacts.pats_ok for CRulesCK.patsK, with the conclusions stated
   against the uncut call memory.  Generic: no address, no decoder fact. *)
Lemma cut_chunks_ok : forall E m base cs o n, Forall (chunk_ok zsegs E m base) cs ->
  Forall (chunk_ok zsegs E m base) (YP09.cut_chunks cs o n).
Proof.
intros E m base cs o n H. rewrite Forall_forall in H |- *. intros c' Hc'.
destruct (cut_sub cs o n c' Hc') as (c & Hc & Hs & _).
apply (chunk_okh_ok E m base (fun _ => False)); [|intros i _ X; exact X].
apply (sub_okh E m m base (fun _ => False) (fun _ => False) c c'); [exact (chunk_ok_h _ _ _ _ _ (H c Hc)) | exact Hs |].
intros i _ _. split; [intros X; exact X | reflexivity].
Qed.
Lemma havoc_skel : forall rs b o n, skeleton (NativeWorld.Exp.ZERO12VRulesBase.havoc rs b o n) = skeleton rs.
Proof.
intros rs b o n. unfold NativeWorld.Exp.ZERO12VRulesBase.havoc, skeleton. rewrite map_map. apply map_ext.
intros r. destruct (obase_eqb (r_base r) b); reflexivity.
Qed.
Lemma havoc_ext : forall rs b o n, map extent_of (NativeWorld.Exp.ZERO12VRulesBase.havoc rs b o n) = map extent_of rs.
Proof.
intros rs b o n. unfold NativeWorld.Exp.ZERO12VRulesBase.havoc. rewrite map_map. apply map_ext.
intros r. destruct (obase_eqb (r_base r) b); reflexivity.
Qed.
Lemma havoc_ok : forall E m rs b o n, mem_ok zsegs E m rs -> mem_ok zsegs E m (NativeWorld.Exp.ZERO12VRulesBase.havoc rs b o n).
Proof.
intros E m rs b o n (Hwf & Hok & Hpd). split; [|split].
- clear Hok Hpd. unfold NativeWorld.Exp.ZERO12VRulesBase.havoc. induction rs as [|r t IH]; [reflexivity|]. cbn [regions_wf map] in Hwf |- *.
  apply andb_prop in Hwf as [W1 W2]. rewrite (IH W2), andb_true_r.
  destruct (obase_eqb (r_base r) b); [|exact W1].
  unfold region_wf in W1 |- *. cbn [r_lo r_hi r_wlo r_whi r_chunks]. apply andb_prop in W1 as [W1 W3].
  rewrite W1. cbn [andb]. apply cut_chunks_inside.
  change (forallb (chunk_inside (YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) (r_chunks r))) (r_chunks r) = true).
  destruct r; exact W3.
- rewrite Forall_forall in Hok |- *. intros r' Hr'. unfold NativeWorld.Exp.ZERO12VRulesBase.havoc in Hr'.
  apply in_map_iff in Hr' as (r & <- & Hr). destruct (Hok r Hr) as (R1 & R2 & R3 & R4).
  destruct (obase_eqb (r_base r) b); [|exact (conj R1 (conj R2 (conj R3 R4)))].
  unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks].
  split; [exact R1|]. split; [exact R2|]. split; [exact R3|]. apply cut_chunks_ok. exact R4.
- eapply pairwise_disjoint_extents; [|exact Hpd]. symmetry. apply havoc_ext.
Qed.
Lemma precut_skel : forall cells rs, skeleton (precut rs cells) = skeleton rs.
Proof.
induction cells as [|[[[b o] n] new] t IH]; intros rs; cbn [precut]; [reflexivity|]. rewrite IH. apply havoc_skel.
Qed.
Lemma precut_ok : forall E m cells rs, mem_ok zsegs E m rs -> mem_ok zsegs E m (precut rs cells).
Proof.
intros E m cells. induction cells as [|[[[b o] n] new] t IH]; intros rs H; cbn [precut]; [exact H|].
apply IH. apply havoc_ok. exact H.
Qed.
Lemma pats_skel : forall rs cells rs', pats rs cells = Some rs' -> skeleton rs' = skeleton rs.
Proof.
intros rs cells rs' H. unfold pats in H. destruct (pforgets rs cells) as [r1|] eqn:Hf; [|discriminate].
assert (Sk1 : forall cs rs0 rs1, pforgets rs0 cs = Some rs1 -> skeleton rs1 = skeleton rs0).
{ induction cs as [|[[[b0 o0] n0] new0] t IH]; intros rs0 rs1 Hq; cbn [pforgets] in Hq; [injection Hq as <-; reflexivity|].
  destruct (pwrite rs0 b0 o0 n0 []) as [r2|] eqn:Hw0; [|discriminate]. rewrite (IH _ _ Hq). exact (pwrite_skel _ _ _ _ _ _ Hw0). }
assert (Sk2 : forall cs rs0 rs1, padds rs0 cs = Some rs1 -> skeleton rs1 = skeleton rs0).
{ induction cs as [|[[[b0 o0] n0] new0] t IH]; intros rs0 rs1 Hq; cbn [padds] in Hq; [injection Hq as <-; reflexivity|].
  destruct (pwrite rs0 b0 o0 n0 new0) as [r2|] eqn:Hw0; [|discriminate]. rewrite (IH _ _ Hq). exact (pwrite_skel _ _ _ _ _ _ Hw0). }
rewrite (Sk2 _ _ _ H). exact (Sk1 _ _ _ Hf).
Qed.
Lemma patsK_skel : forall rs cells rs', patsK rs cells = Some rs' -> skeleton rs' = skeleton rs.
Proof. intros rs cells rs' H. unfold patsK in H. rewrite (pats_skel _ _ _ H). apply precut_skel. Qed.
(* THE PATTERN THEOREM, pre-cut form *)
Theorem patsK_ok : forall E (m m1 : word -> option byte) rs cells rs',
  mem_ok zsegs E m rs -> patsK rs cells = Some rs' -> forallb pcell_wf cells = true ->
  (forall x, 0 <= x < 2 ^ 64 -> ~ in_cells E cells x -> mbyte zsegs m1 x = mbyte zsegs m x) ->
  (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs m x -> writable_at zsegs m1 x) ->
  Forall (fun c : pcell => let '(b, _, _, new) := c in Forall (chunk_ok zsegs E m1 (base_val E b)) new) cells ->
  mem_ok zsegs E m1 rs' /\ skeleton rs' = skeleton rs /\ (forall x, in_cells E cells x -> in_wrange E rs x).
Proof.
intros E m m1 rs cells rs' HM H Hwf Hfr Hw Hc. unfold patsK in H.
destruct (pats_ok E m m1 (precut rs cells) cells rs' (precut_ok E m cells rs HM) H Hwf Hfr Hw Hc) as (H1 & H2 & H3).
split; [exact H1|]. split; [rewrite H2; apply precut_skel|].
intros x Hx. apply (in_wrange_skeleton E (precut rs cells) rs x (precut_skel cells rs)). exact (H3 x Hx).
Qed.
(* ---- small pieces of CLJR modules that import the decoder's contract (copied verbatim) ---- *)
(* CljrSpec.dims_g (decoder-neutral: Targa's BigS/Y216SpecG.dims_g) and CDecChk.dims_g_rng *)
Definition dims_g (w ht : Z) : Prop := 0 <= w /\ 0 <= ht /\ (w + 128) * (ht + 128) < 2 ^ 28.
Lemma dims_g_rng : forall w ht, dims_g w ht -> 0 <= w < 2 ^ 21 /\ 0 <= ht < 2 ^ 21.
Proof. intros w ht (H1 & H2 & H3). split; nia. Qed.
(* CDecGb.ap_readable *)
Lemma ap_readable : forall (m : word -> option byte) i, 0 <= i < 16 -> exists b, mbyte zsegs m (AP + i) = Some b.
Proof.
assert (C : forallb (fun k => match img_byte zsegs (AP + Z.of_nat k) with Some _ => true | None => false end) (seq 0 16) = true)
  by (vm_compute; reflexivity).
intros m i Hi. rewrite forallb_forall in C. specialize (C (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in C by lia.
unfold mbyte. destruct (m (Z_to_bv 64 (AP + i))) as [b|]; [exists b; reflexivity|].
unfold img_byte in C. destruct (seg_rom zsegs (Z_to_bv 64 (AP + i))) as [b|]; [exists b; reflexivity | discriminate C].
Qed.
(* CDecExt.SARC *)
Definition SARC (w ht s : Z) : Prop := s = 2 ^ 32.
End NativeWorldImage.
