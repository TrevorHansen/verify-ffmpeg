(* ChkP: PROVED (check soundness lemmas).
   Content: soundness of the table's boolean checks (ltu_ok, dimg_ok_sound, ...).
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/ChkP.v (logical NativeWorld.Exp.Canon.ChkP); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).  The decoder-local inputs it imports
   (NativeWorld.Exp.Canon.Params: FMT, CODEC, WAK, STEP, CS, VS, PIXDESC, AL_JT, pf) are written per decoder.
   Generated from runs/canon-template3/src/gen/ChkP.v by runs/canon-template3/scripts/mk_templates.py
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
From NativeWorld.ZERO12V.Codec.Log Require Import AvLog.
Require NativeWorld.Lib.ZAllocator NativeWorld.Exp.VnWire.
Require NativeWorld.Lib.Reusable.YI5c.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase ImgRo.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2SpecN.
From NativeWorld.Exp.Canon Require Import OkHelpP.
(* ChkP: CDecChk / CImgRoLink over DecCanon (generic) *)
(* ---- CDecChk.v body (CLJR installed text, substituted by scripts/liftP.py) ---- *)

(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/Link/Dec4ChkS.v lines 227-347 ---- *)
(* ================= soundness of Dec4Chk's cell checks =================
   lit4 / lit8: a literal cell (lit_at) gives the 4- / 8-byte value;  byte_lit / chunk_lit: a byte-by-byte literal
   chunk gives chunk_ok in every environment;  exact4: an exact cell decided below n gives some value below n;
   leu / ltu: the engine's decisions;  ptr8: an exact pointer cell into a live ghost block. *)
Lemma bow0 : forall i, byte_of_word (Z_to_bv 64 0) i = Z_to_bv 8 0.
Proof. intros i. unfold byte_of_word. rewrite unsigned_lit, zcanon_small by lia. rewrite Z.shiftr_0_l. reflexivity. Qed.
Lemma lit_at_bytes : forall E m rs b o n v, mem_ok zsegs E m rs -> lit_at rs b o n v = true ->
  forall i, 0 <= i < n -> mbyte zsegs m (base_val E b + o + i) = Some (byte_of_word (Z_to_bv 64 v) i).
Proof.
intros E m rs b o n v (_ & Hok & _) H i Hi. unfold lit_at in H. apply existsb_exists in H as (r & Hr & H).
apply andb_prop in H as [Hb H]. apply existsb_exists in H as (c & Hc & H). apply obase_eqb_eq in Hb.
rewrite Forall_forall in Hok. destruct (Hok r Hr) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch. rewrite Hb in Hch.
destruct (c_val c) as [w sv0|l| |] eqn:Hcv; try discriminate.
- destruct sv0 as [z| | | | | | | | | |]; try discriminate.
  repeat rewrite andb_true_iff in H. destruct H as ((H1 & H2) & H3). apply Z.eqb_eq in H1, H2, H3. subst z.
  destruct (Hch c Hc i ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte sv_denot] in B1. injection B1 as <-. rewrite H1 in B2. exact B2.
- repeat rewrite andb_true_iff in H. destruct H as ((H1 & H2) & H3). apply Z.eqb_eq in H1. apply Z.leb_le in H2, H3. subst v.
  destruct (Hch c Hc (o + i - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-.
  replace (base_val E b + c_off c + (o + i - c_off c)) with (base_val E b + o + i) in B2 by lia. rewrite B2, bow0. reflexivity.
Qed.
Lemma lit4 : forall E m rs b o v, mem_ok zsegs E m rs -> lit_at rs b o 4 v = true -> 0 <= v < 2 ^ 32 ->
  fld4 m (base_val E b + o) v.
Proof.
intros E m rs b o v HM H Hv k Hk. rewrite (lit_at_bytes E m rs b o 4 v HM H (Z.of_nat k) ltac:(lia)).
rewrite byte4 by lia. rewrite Nat2Z.id. reflexivity.
Qed.
Lemma lit8 : forall E m rs b o v, mem_ok zsegs E m rs -> lit_at rs b o 8 v = true -> 0 <= v < 2 ^ 64 ->
  fld8 m (base_val E b + o) v.
Proof.
intros E m rs b o v HM H Hv k Hk. unfold fld8, word_mem. rewrite (lit_at_bytes E m rs b o 8 v HM H (Z.of_nat k) ltac:(lia)).
rewrite byte8 by lia. reflexivity.
Qed.
(* chunk_byte agrees with the chunk's own bytes *)
Lemma chunk_byte_cbyte : forall E a c j x, chunk_byte c j = Some x ->
  0 <= j - c_off c < c_len c /\ cbyte zsegs E a (c_val c) (j - c_off c) = Some (Z_to_bv 8 x).
Proof.
intros E a c j x H. unfold chunk_byte in H.
destruct ((c_off c <=? j) && (j <? c_off c + c_len c)) eqn:Hr; [|discriminate].
apply andb_prop in Hr as [R1 R2]. apply Z.leb_le in R1. apply Z.ltb_lt in R2. split; [lia|].
destruct (c_val c) as [w sv0|l| |] eqn:Hcv; try discriminate.
- destruct sv0 as [z| | | | | | | | | |]; try discriminate.
  destruct ((Z.of_N w <=? 8) && (0 <=? z) && (z <? 2 ^ 64)) eqn:Hz; [|discriminate]. injection H as <-.
  repeat rewrite andb_true_iff in Hz. destruct Hz as ((Z1 & Z2) & Z3). apply Z.leb_le in Z2. apply Z.ltb_lt in Z3.
  cbn [cbyte sv_denot]. f_equal. unfold byte_of_word. rewrite unsigned_lit, zcanon_small by lia.
  rewrite Z.shiftr_div_pow2 by lia. apply bv_eq. rewrite !Z_to_bv_unsigned. unfold bv_wrap. change (bv_modulus 8) with 256.
  rewrite Z.mod_mod by lia. reflexivity.
- injection H as <-. cbn [cbyte]. reflexivity.
Qed.
Lemma byte_lit_sound : forall E m rs b j v, mem_ok zsegs E m rs -> byte_lit rs b j v = true ->
  mbyte zsegs m (base_val E b + j) = Some (Z_to_bv 8 v).
Proof.
intros E m rs b j v (_ & Hok & _) H. unfold byte_lit in H. apply existsb_exists in H as (r & Hr & H).
apply andb_prop in H as [Hb H]. apply existsb_exists in H as (c & Hc & H). apply obase_eqb_eq in Hb.
destruct (chunk_byte c j) as [x|] eqn:Hx; [|discriminate]. apply Z.eqb_eq in H. subst x.
rewrite Forall_forall in Hok. destruct (Hok r Hr) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch. rewrite Hb in Hch.
destruct (chunk_byte_cbyte E (base_val E b + c_off c) c j v Hx) as (Hi & Hcb).
destruct (Hch c Hc (j - c_off c) Hi) as (bb & B1 & B2). rewrite Hcb in B1. injection B1 as <-.
replace (base_val E b + c_off c + (j - c_off c)) with (base_val E b + j) in B2 by lia. exact B2.
Qed.
Lemma chunk_lit_sound : forall E m rs b base ch, mem_ok zsegs E m rs -> chunk_lit rs b base ch = true ->
  forall E', chunk_ok zsegs E' m (base_val E b + base) ch.
Proof.
intros E m rs b base ch HM H E' i Hi. unfold chunk_lit in H. rewrite forallb_forall in H.
specialize (H (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in H by lia.
destruct (chunk_byte ch (c_off ch + i)) as [v|] eqn:Hv; [|discriminate].
pose proof (byte_lit_sound E m rs b _ v HM H) as Hm.
destruct (chunk_byte_cbyte E' (base_val E b + base + c_off ch) ch (c_off ch + i) v Hv) as (_ & Hcb).
replace (c_off ch + i - c_off ch) with i in Hcb by lia.
exists (Z_to_bv 8 v). split; [exact Hcb|]. replace (base_val E b + base + c_off ch + i) with (base_val E b + (base + c_off ch + i)) by lia.
exact Hm.
Qed.
(* the engine's decisions *)
Lemma ltu_ok : forall E G v n, facts_ok E G -> ltu G v n = true -> 0 <= n < 2 ^ 64 -> 0 <= U E v < n.
Proof.
intros E G v n HG H Hn. pose proof (dec_true_ok E G _ _ _ HG H) as Hb. cbn [branch_taken] in Hb. unfold bv_ltu in Hb.
apply Z.ltb_lt in Hb. change (sv_denot E (SLit n)) with (Z_to_bv 64 n) in Hb.
rewrite unsigned_lit, zcanon_small in Hb by lia. pose proof (U_range E v). unfold U in *. lia.
Qed.
Lemma leu_ok : forall E G v n, facts_ok E G -> leu G v n = true -> 0 <= n < 2 ^ 64 -> 0 <= U E v <= n.
Proof.
intros E G v n HG H Hn. pose proof (dec_true_ok E G _ _ _ HG H) as Hb. cbn [branch_taken] in Hb. apply negb_true_iff in Hb.
unfold bv_ltu in Hb. apply Z.ltb_ge in Hb. change (sv_denot E (SLit n)) with (Z_to_bv 64 n) in Hb.
rewrite unsigned_lit, zcanon_small in Hb by lia. pose proof (U_range E v). unfold U in *. lia.
Qed.
(* the relaxed decisions (Dec4Chk, 2026-11-19) *)
Lemma eqv4_ok : forall E G a b, facts_ok E G -> eqv4 G a b = true -> U E a = U E b.
Proof.
intros E G a b HG H. unfold eqv4 in H. apply orb_prop in H as [H|H].
- apply sv_eqb_eq in H. subst b. reflexivity.
- pose proof (dec_true_ok E G _ _ _ HG H) as Hb. rewrite branch_eq_U in Hb. apply Z.eqb_eq in Hb. exact Hb.
Qed.
Lemma lin_dec_ok : forall E G c a b, facts_ok E G -> lin_dec G c a b = true -> branch_taken c (sv_denot E a) (sv_denot E b) = true.
Proof.
intros E G c a b HG H. unfold lin_dec in H. destruct (decideL G c a b) as [[|]|] eqn:Hd; try discriminate.
exact (decideL_sound E G c a b true HG Hd).
Qed.
Lemma ltuL31_ok : forall E G v, facts_ok E G -> ltuL G v (2 ^ 31) = true -> 0 <= U E v < 2 ^ 31.
Proof.
intros E G v HG H. unfold ltuL in H. apply orb_prop in H as [H|H].
- exact (ltu31_ok E G v HG H).
- pose proof (lin_dec_ok E G _ _ _ HG H) as Hb. cbn [branch_taken] in Hb. unfold bv_ltu in Hb.
  apply Z.ltb_lt in Hb. change (sv_denot E (SLit (2 ^ 31))) with (Z_to_bv 64 (2 ^ 31)) in Hb.
  rewrite unsigned_lit, zcanon_small in Hb by lia. pose proof (U_range E v). unfold U in *. lia.
Qed.
Lemma geuL_ok : forall E G a b, facts_ok E G -> geuL G a b = true -> U E b <= U E a.
Proof.
intros E G a b HG H. unfold geuL in H.
assert (Hb : branch_taken BC_GEU (sv_denot E a) (sv_denot E b) = true).
{ apply orb_prop in H as [H|H]; [exact (dec_true_ok E G _ _ _ HG H) | exact (lin_dec_ok E G _ _ _ HG H)]. }
cbn [branch_taken] in Hb. apply negb_true_iff in Hb. unfold bv_ltu in Hb. apply Z.ltb_ge in Hb. unfold U. lia.
Qed.
Lemma exact4_sound : forall E m ss b o n, mem_ok zsegs E m (ss_mem ss) -> facts_ok E (ss_facts ss) ->
  exact4 ss b o n = true -> 0 < n <= 2 ^ 32 -> exists v, fld4 m (base_val E b + o) v /\ 0 <= v < n.
Proof.
intros E m ss b o n HM HG H Hn. unfold exact4 in H.
destruct (cval_at (ss_mem ss) b o 4) as [v|] eqn:Hc.
- pose proof (ltu_ok E _ v n HG H ltac:(lia)) as Hv. exists (U E v). split; [exact (cval4 E m _ b o v HM Hc ltac:(lia)) | exact Hv].
- exists 0. split; [exact (lit4 E m _ b o 0 HM H ltac:(lia)) | lia].
Qed.

(* ---- from in-progress-proofs/ffmpeg-targa-main/theories/Codec/BigD/Dec6Chk.v lines 242-284 ---- *)
(* ---------- what the check says ---------- *)
(* dims_g_rng: OkHelpP.dims_g_rng (identical) *)
Lemma dimg_ok_sound : forall E G w h, facts_ok E G -> dimg_ok G w h = true -> dims_g (U E w) (U E h).
Proof.
intros E G w h HG H. unfold dimg_ok in H. apply andb_prop in H as [H Hp]. apply andb_prop in H as [Hw Hh].
pose proof (ltu_ok E G w (2 ^ 31) HG Hw ltac:(lia)) as Rw. pose proof (ltu_ok E G h (2 ^ 31) HG Hh ltac:(lia)) as Rh.
pose proof (ltu_ok E G _ (2 ^ 28) HG Hp ltac:(lia)) as Rp.
unfold dimg_prod, U in Rp. cbn [sv_denot] in Rp. unfold alu64, alu in Rp. cbn [mul_div] in Rp.
rewrite bv_mul_unsigned, !bv_add_unsigned in Rp. unfold U in Rw, Rh.
change (bv_unsigned (sv_denot E (SLit 128))) with (bv_unsigned (Z_to_bv 64 128)) in Rp.
rewrite Z_to_bv_unsigned in Rp. unfold bv_wrap, bv_modulus in Rp. change (2 ^ Z.of_N 64) with (2 ^ 64) in Rp.
change ((128 mod 2 ^ 64)) with 128 in Rp.
set (a := bv_unsigned (sv_denot E w)) in *. set (b := bv_unsigned (sv_denot E h)) in *.
assert (E1 : (a + 128) mod 2 ^ 64 = a + 128) by (apply Z.mod_small; lia).
assert (E2 : (b + 128) mod 2 ^ 64 = b + 128) by (apply Z.mod_small; lia).
rewrite E1, E2 in Rp.
assert (E3 : ((a + 128) * (b + 128)) mod 2 ^ 64 = (a + 128) * (b + 128)) by (apply Z.mod_small; nia).
rewrite E3 in Rp.
unfold dims_g, U. fold a b. lia.
Qed.

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Variable pK : Canon.DecCanon.canon_p.
Hypothesis DIMSV : forall E G w h, facts_ok E G -> Canon.DecCanon.cp_dims pK G w h = true -> dims_g (U E w) (U E h).
Lemma dimg_pre : forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k,
  InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k -> Canon.DecCanon.dimg_chk pK ss = true ->
  exists bc oc w ht, sr_get (ss_regs ss) 10 = SOff bc oc /\
    fld4 (ms_mem ms) (u E bc + oc + 112) w /\ fld4 (ms_mem ms) (u E bc + oc + 116) ht /\ dims_g w ht.
Proof.
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k HI H.
destruct HI as ((HI2 & _) & _). pose proof HI2 as ((HS & _) & _).
pose proof HS as (_ & _ & _ & _ & _ & _ & _ & HM & HG).
unfold Canon.DecCanon.dimg_chk in H. destruct (sr_get (ss_regs ss) 10) as [| bc oc | | | | | | | | | ] eqn:R10; try discriminate.
destruct (cval_at (ss_mem ss) (Some bc) (oc + 112) 4) as [vw|] eqn:Cw; [|discriminate].
destruct (cval_at (ss_mem ss) (Some bc) (oc + 116) 4) as [vh|] eqn:Ch; [|discriminate].
pose proof (DIMSV E _ vw vh HG H) as D. pose proof (dims_g_rng _ _ D) as (Rw & Rh).
exists bc, oc, (U E vw), (U E vh). split; [reflexivity|].
pose proof (cval4 E (ms_mem ms) _ _ _ _ HM Cw ltac:(lia)) as Fw. pose proof (cval4 E (ms_mem ms) _ _ _ _ HM Ch ltac:(lia)) as Fh.
cbn [base_val] in Fw, Fh. fold (u E bc) in Fw, Fh.
replace (u E bc + oc + 112) with (u E bc + (oc + 112)) by lia. replace (u E bc + oc + 116) with (u E bc + (oc + 116)) by lia.
split; [exact Fw|]. split; [exact Fh|]. exact D.
Qed.
End m.

(* ---- from in-progress-proofs/ffmpeg-cljr-main/theories/Codec/Link/CljrShortClosed.v lines 247-276 ---- *)
Lemma img_chk_sound : forall E m rs a n, mem_ok zsegs E m rs -> img_chk rs a n = true ->
  forall i, 0 <= i < n -> exists b, seg_rom zsegs (Z_to_bv 64 (a + i)) = Some b /\ mbyte zsegs m (a + i) = Some b.
Proof.
intros E m rs a n (_ & Hok & _) H i Hi. unfold img_chk in H. apply existsb_exists in H as (r & Hr & H).
apply andb_prop in H as [Hb H]. apply existsb_exists in H as (c & Hc & H).
destruct (c_val c) as [| |l|] eqn:Hcv; try discriminate. apply andb_prop in H as [H1 H2].
apply Z.leb_le in H1. apply Z.leb_le in H2. apply obase_eqb_eq in Hb.
rewrite Forall_forall in Hok. destruct (Hok r Hr) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch.
destruct (Hch c Hc (a + i - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (b & B1 & B2).
rewrite Hcv in B1. cbn [cbyte] in B1. unfold img_byte in B1. rewrite Hb in B1, B2. cbn [base_val] in B1, B2.
replace (0 + c_off c + (a + i - c_off c)) with (a + i) in B1, B2 by lia. exists b. split; assumption.
Qed.
Lemma val_at4z_sound : forall E m rs b o, mem_ok zsegs E m rs -> val_at4z rs b o = true -> fld4 m (base_val E b + o) 0.
Proof.
intros E m rs b o (_ & Hok & _) H k Hk. unfold val_at4z in H. apply existsb_exists in H as (r & Hr & H).
apply andb_prop in H as [Hb H]. apply existsb_exists in H as (c & Hc & H). apply obase_eqb_eq in Hb.
rewrite Forall_forall in Hok. destruct (Hok r Hr) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch. rewrite Hb in Hch.
assert (Z0 : Z_to_bv 8 (le_byte 0 4 k) = Z_to_bv 8 0) by (do 4 (destruct k as [|k]; [reflexivity|]); lia).
rewrite Z0.
destruct (c_val c) as [w v|l| |] eqn:Hcv; try discriminate.
- destruct v as [z| | | | | | | | | |]; try discriminate. destruct z; try discriminate.
  apply andb_prop in H as [H1 H2]. apply Z.eqb_eq in H1. apply N.leb_le in H2.
  destruct (Hch c Hc (Z.of_nat k) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte sv_denot] in B1. rewrite H1 in B2. rewrite B2, <- B1.
  rewrite byte4 by lia. rewrite Nat2Z.id, Z0. reflexivity.
- apply andb_prop in H as [H1 H2]. apply Z.leb_le in H1. apply Z.leb_le in H2.
  destruct (Hch c Hc (o + Z.of_nat k - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-.
  replace (base_val E b + c_off c + (o + Z.of_nat k - c_off c)) with (base_val E b + o + Z.of_nat k) in B2 by lia. exact B2.
Qed.

(* the log adapter statement (CljrShortRule.log_adapter, verbatim, at CDecRules.log_chk) *)
Section la. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Variable LOGpre : hstate -> Z -> Prop.
Variable lchk : sstate -> list (nat * sv) -> nat -> bool.
Definition log_adapter : Prop :=
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  lchk ss gs k = true ->
  LOGpre (HS L A (ms_mem ms) md) (bv_unsigned (getr (ms_regs ms) 10%bv)).
End la.

(* ---- from in-progress-proofs/ffmpeg-cljr-main/theories/Codec/Link/CljrShortClosed.v lines 278-326 ---- *)
Section m. Context {rc : RunCeil}.
Local Notation API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation AXr := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) (only parsing).

Lemma cljr_log_adapter : log_adapter API av_log_pre log_chk.
Proof.
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k HIW H.
pose proof HIW as (((HS & HSA & HMR & HW & HB & HH) & Hid) & _).
pose proof HS as (_ & _ & _ & _ & _ & _ & Hregs & HM & HG).
set (mem := ms_mem ms) in *.
unfold log_chk in H. destruct (sr_get (ss_regs ss) 10) as [| bc oc | | | | | | | | |] eqn:R10; try discriminate.
repeat rewrite andb_true_iff in H. destruct H as (((((Hb & Hc) & Hz8) & Hzl) & Hi1) & Hi2).
destruct (cval_at (ss_mem ss) (Some bc) oc 8) as [v|] eqn:Cc; [|discriminate].
destruct v as [z| | | | | | | | | |]; try discriminate. apply Z.eqb_eq in Hc. subst z.
pose proof YM05.alloc_ceiling_val as ACV.
destruct (in_blk_ok API E L A mem md _ gs k bc oc (oc + 12) HG HH HMR Hb) as (pc & sc & Hpc1 & Hpca & Hoc0 & Hoc1 & Hcl & Hch).
set (c := bv_unsigned (getr (ms_regs ms) 10%bv)).
assert (Ec : c = u E bc + oc).
{ unfold c. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite R10.
  rewrite u_den. cbn [zden]. rewrite !(zc_small (u E bc + oc)) by lia. reflexivity. }
unfold av_log_pre, h8, h4. cbn [h_mem]. fold mem.
split; [lia|]. split; [lia|]. split.
{ destruct (Z_le_gt_dec (c + 12) AL_CLS) as [|G1]; [left; assumption|].
  destruct (Z_le_gt_dec (AL_LVL + 4) c) as [|G2]; [right; assumption|]. exfalso.
  set (x := Z.max c AL_CLS).
  apply (ax_blocks_img AXr L A mem md pc sc (x - u E bc) HMR Hpc1 ltac:(unfold x; lia)).
  rewrite Hpca. replace (u E bc + (x - u E bc)) with x by lia.
  apply al_img. unfold x, AL_CLS, AL_LVL in *. lia. }
split.
{ pose proof (cval8 E mem _ _ _ _ HM Cc) as F. cbn [base_val] in F. fold (u E bc) in F.
  assert (UC : U E (SLit AL_CLS) = AL_CLS) by (unfold U; cbn [sv_denot]; rewrite unsigned_lit, zcanon_small by (unfold AL_CLS; lia); reflexivity).
  rewrite UC in F. replace c with (u E bc + oc) by lia. exact F. }
split.
{ pose proof (val_at4z_sound E mem _ _ _ HM Hz8) as F. cbn [base_val] in F. fold (u E bc) in F.
  replace (c + 8) with (u E bc + (oc + 8)) by lia. exact F. }
split.
{ intros k' Hk'. destruct (img_chk_sound E mem _ _ _ HM Hi1 (Z.of_nat k') ltac:(lia)) as (b & R & M).
  rewrite (rom_ver k' Hk') in R. injection R as <-. exact M. }
split.
{ intros k' Hk'. destruct (img_chk_sound E mem _ _ _ HM Hi1 (4 + Z.of_nat k') ltac:(lia)) as (b & R & M).
  replace (AL_CLS + 24 + (4 + Z.of_nat k')) with (AL_CLS + 28 + Z.of_nat k') in R, M by lia.
  rewrite (rom_off k' Hk') in R. injection R as <-. exact M. }
split.
{ intros k' Hk'. destruct (img_chk_sound E mem _ _ _ HM Hi2 (Z.of_nat k') ltac:(lia)) as (b & R & M).
  rewrite (rom_cb k' Hk') in R. injection R as <-. exact M. }
pose proof (val_at4z_sound E mem _ _ _ HM Hzl) as F. cbn [base_val] in F. exact F.
Qed.

(* ================= THE SHORT-PACKET RULE, CLOSED ================= *)
End m.
(* ---- CImgRoLink.v: img_ro_of_chk and ro_img_same (verbatim) ---- *)
Section ir. Context {rc : RunCeil}.
Lemma img_ro_of_chk : forall rs0 E m (rs : smem) L A md, mem_ok zsegs E m rs ->
  forallb (fun an => img_chk rs (fst an) (snd an)) rs0 = true -> IMG_RO rs0 (HS L A m md).
Proof.
intros rs0 E m rs L A md Hm H. unfold IMG_RO. rewrite Forall_forall. rewrite forallb_forall in H.
intros (a, n) Hin i Hi. cbn [fst snd h_mem] in *. pose proof (H (a, n) Hin) as Hc. cbn [fst snd] in Hc.
destruct (img_chk_sound E m rs a n Hm Hc i Hi) as (b & B1 & B2). rewrite B2. unfold img_byte. rewrite B1. reflexivity.
Qed.
Lemma ro_img_same : forall h a n, ro_same h a n -> img_same h a n.
Proof. intros h a n H. exact H. Qed.
End ir.
End NativeWorldImage.
