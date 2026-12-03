(* GuardP: PROVED: guard_okP, as_ok_guardAp, guard_tokP, guard_heldP.
   Content: the guard obligation of the guarded sites (DecCanonGp.guardAp) for
   any outcome case with 1 <= w, 1 <= ht, from PREV and DIMS; as_ok carries over to the guarded site.
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/GuardP.v (logical NativeWorld.Exp.Canon.GuardP); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).  The decoder-local inputs it imports
   (NativeWorld.Exp.Canon.Params: FMT, CODEC, WAK, STEP, CS, VS, PIXDESC, AL_JT, pf) are written per decoder.
   Generated from runs/canon-template3/src/gen/GuardP.v by runs/canon-template3/scripts/mk_templates.py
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
From NativeWorld.Exp.Canon Require Import OkHelpP OkAdP.
Require NativeWorld.Exp.Canon.DecCanonGp.
(* GuardP (runs/canon-adapters2 step 5): variant G''s GUARD obligation, generic over the decoder: for any
   allocating site N whose own check implies the state's atom bounds (the canonical sites wrap_extraK: cok_extraK's
   ss_atoms_lt) and any outcome case with 1 <= w, 1 <= ht, the guard conditions of DecCanonGp.guardAp hold in every
   environment agreeing with the call's below k; and as_ok carries over to the guarded site.  Decoder facts used: PREV
   (the canonical precondition view: h4 ctx+112 w, h4 ctx+116 ht, dims_g, ctx+112 in a live block) and DIMS (the
   record's dims check bounds both cells below 2^31; for X1's default dimg_ok this is CDecChk.dimg_ok_sound). *)
Lemma agree_trans_le : forall k1 k2 E1 E2 E3, env_agree k1 E1 E2 -> env_agree k2 E2 E3 -> (k1 <= k2)%nat ->
  env_agree k1 E1 E3.
Proof.
intros k1 k2 E1 E2 E3 [A1 D1] [A2 D2] Hk. split; [|rewrite D2; exact D1].
intros n Hn. rewrite (A2 n ltac:(lia)). exact (A1 n Hn).
Qed.
Lemma conds_ok_app : forall E l1 l2, conds_ok E (l1 ++ l2) <-> conds_ok E l1 /\ conds_ok E l2.
Proof. intros E l1 l2. induction l1 as [|c l IH]; cbn [app conds_ok]; [tauto|]. rewrite IH. tauto. Qed.
Lemma cval_at_atoms : forall k rs b o w v, mem_atoms_lt k rs = true -> cval_at rs b o w = Some v -> sv_atoms_lt k v = true.
Proof.
intros k rs b o w v H Hv. induction rs as [|r t IH]; cbn [cval_at] in Hv; [discriminate|].
cbn [mem_atoms_lt forallb] in H. apply andb_prop in H as [Hr Ht].
destruct (obase_eqb (r_base r) b); [|exact (IH Ht Hv)].
destruct (List.find (is_cv o w) (r_chunks r)) as [c|] eqn:Hf; [|exact (IH Ht Hv)].
apply find_some in Hf as [Hin _]. unfold region_atoms_lt in Hr. apply andb_prop in Hr as [_ Hr].
rewrite forallb_forall in Hr. specialize (Hr c Hin).
destruct (c_val c) as [w' v'| | |] eqn:Hcv; try discriminate. injection Hv as <-. cbn in Hr. exact Hr.
Qed.
Lemma ltu_guard : forall E bc oc v c u, bv_unsigned (sv_denot E (SOff bc oc)) = c -> bv_unsigned (sv_denot E v) = u ->
  1 <= u -> c + u < 2 ^ 64 -> acond_ok E (mkAC BC_LTU (SOff bc oc) (SAlu ALU_ADD (SOff bc oc) v)).
Proof.
intros E bc oc v c u Hc Hu U1 U2. unfold acond_ok. cbn [ac_c ac_a ac_b branch_taken]. unfold bv_ltu. apply Z.ltb_lt.
pose proof (bv_unsigned_in_range _ (sv_denot E (SOff bc oc))) as R. rewrite Hc in R.
remember (sv_denot E (SOff bc oc)) as X eqn:EX. remember (sv_denot E v) as Y eqn:EY.
change (sv_denot E (SAlu ALU_ADD (SOff bc oc) v)) with (alu64 ALU_ADD (sv_denot E (SOff bc oc)) (sv_denot E v)).
rewrite <- EX, <- EY. unfold alu64, alu. cbn beta iota. rewrite bv_add_unsigned, Hc, Hu.
unfold bv_wrap, bv_modulus. change (2 ^ Z.of_N 64) with (2 ^ 64). rewrite Z.mod_small by lia. lia.
Qed.
(* the cell value read through cval_at at E is the concrete 4-byte cell, given the bound from the dims check *)
Lemma cell_val : forall E (m : word -> option byte) rs bc oc o v c w, mem_ok zsegs E m rs -> cval_at rs (Some bc) (oc + o) 4 = Some v ->
  c = (base_val E (Some bc) + oc) mod 2 ^ 64 -> fld4 m (c + o) w -> 0 <= w < 2 ^ 32 -> 0 <= U E v < 2 ^ 31 -> U E v = w.
Proof.
intros E m rs bc oc o v c w HM Hv Hc Hw Rw Rv.
assert (F : fld4 m (c + o) (bv_unsigned (sv_denot E v))).
{ intros kk Hk. rewrite (mbyte_wrap _ (c + o + Z.of_nat kk) (base_val E (Some bc) + (oc + o) + Z.of_nat kk)).
  - rewrite (cval_at_sound E m rs (Some bc) (oc + o) 4 v HM Hv (Z.of_nat kk) ltac:(cbn; lia)).
    rewrite <- (le_byte_of_word (sv_denot E v) kk ltac:(lia)). rewrite (le_byte_48 _ kk Hk). reflexivity.
  - rewrite Hc. rewrite <- Z.add_assoc. rewrite Z.add_mod_idemp_l by lia. f_equal. lia. }
pose proof (fld4_inj' _ _ _ _ F Hw) as Q. unfold U in *. rewrite !Z.mod_small in Q by lia. exact Q.
Qed.
Section gd. Context {rc : RunCeil}.
Local Notation API := (TAPI rc) (only parsing).
Variables (PAD PC : Z) (pp : Canon.DecCanon.canon_p) (Sd : scontract Args8).
Hypothesis PREV : forall h a, sc_pre Sd h a -> cpre PAD h a.
Hypothesis DIMS : forall E G w h, facts_ok E G -> Canon.DecCanon.cp_dims pp G w h = true -> 0 <= U E w < 2 ^ 31 /\ 0 <= U E h < 2 ^ 31.
Definition GUARDp (N : asite) (case : hstate -> Args8 -> hstate -> Z -> Prop) : Prop :=
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (NativeWorld.Exp.Drv6S1.gbx E gs) k ->
  ss_pc ss = PC ->
  sr_get (ss_regs ss) 2 = SOff 0 sp -> spZ (ms_regs ms) = bv_unsigned (ew E 0) + sp ->
  zs_chk (a_z (Canon.DecCanonGp.guardAp pp N)) ss gs k = true ->
  Gc E ss ms md L A gs k a -> fc_pre (to_fc API Sd) (cstate ms md L A) a ->
  forall h' r, case (HS L A (ms_mem ms) md) a h' r ->
  forall E', env_agree k E E' -> conds_ok E' (Canon.DecCanonGp.guard_conds ss).
Theorem as_ok_guardAp : forall N case, as_ok API Args8 Sd PC Gc N case -> GUARDp N case ->
  as_ok API Args8 Sd PC Gc (Canon.DecCanonGp.guardAp pp N) case.
Proof.
intros N case H HG E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a HI Hpc H2 Hsp Hck HGc Hfp.
pose proof Hck as Hck0. cbn [a_z Canon.DecCanonGp.guardAp zs_chk] in Hck. apply andb_prop in Hck as [_ Hck].
destruct (H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a HI Hpc H2 Hsp Hck HGc Hfp) as [Hw Hr].
split; [exact Hw|]. intros h' r Hc.
pose proof (HG E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a HI Hpc H2 Hsp Hck0 HGc Hfp h' r Hc) as Hgd.
destruct (Hr h' r Hc) as (R1 & R2 & R3 & R4 & R5 & mem1 & M1 & M2 & M3 & M4 & M5 & Hext).
split; [exact R1|]. split; [exact R2|]. split; [exact R3|]. split; [exact R4|]. split; [exact R5|].
exists mem1. split; [exact M1|]. split; [exact M2|]. split; [exact M3|]. split; [exact M4|]. split; [exact M5|].
intros E1 mem' P1 HA1 HM1 HF1 HS1 HMR HB.
destruct (Hext E1 mem' HA1 HM1 HF1 HS1 HMR HB) as (E2 & HA2 & X1 & (Fa & Fc & Fl) & X3 & X4).
exists E2. split; [exact HA2|]. split; [exact X1|]. split.
- cbn [Canon.DecCanonGp.guardAp a_facts facts_ok f_atoms f_conds f_alias]. split; [exact Fa|]. split; [|exact Fl].
  apply conds_ok_app. split; [|exact Fc].
  apply Hgd. apply (agree_trans_le k (k + KSTEP) E E1 E2 HA1 HA2). lia.
- exact (conj X3 X4).
Qed.
Theorem guard_okP : forall N case,
  (forall ss gs k, zs_chk (a_z N) ss gs k = true -> ss_atoms_lt k ss = true) ->
  (forall h c f g p sz w ht d h' r, case h (c, f, g, p, sz, w, ht, d) h' r -> 1 <= w /\ 1 <= ht) ->
  GUARDp N case.
Proof.
intros N case NAT CD E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a HIW Hpc Hsp2 Hsp Hck HGc Hfpre h' r Hc E' HA.
cbn [a_z Canon.DecCanonGp.guardAp zs_chk] in Hck. apply andb_prop in Hck as [Hd Hck].
pose proof (NAT _ _ _ Hck) as SSA. unfold ss_atoms_lt in SSA. repeat rewrite andb_true_iff in SSA. destruct SSA as (((RAL & MAL0) & FAL) & _).
pose proof HIW as (((HSt & HSA & HMR & HW & HB & HH) & Hid) & _).
pose proof HSt as (_ & _ & _ & _ & _ & _ & Hregs & HM & HGf).
destruct a as [[[[[[[c f] g] p] sz] w] ht] d]. destruct (CD _ _ _ _ _ _ _ _ _ _ _ Hc) as (W1 & H1). destruct HGc as (Ec & _).
pose proof Hfpre as (_ & _ & Hpre). cbn [to_fc fc_pre hs cstate s_L s_A s_mem s_md] in Hpre. apply PREV in Hpre. unfold cpre in Hpre.
destruct Hpre as (Hw & Hh & Rd & Hd8 & Hsz4 & Rsz & Hgr & D1 & D2 & D3 & Hc0 & Hp0 & Hc1 & Hd0 & Hdb &
  Hnfp & Hinit & Hlog & Hgbp & Hgc & Hg47 & Hinb & Hf0 & Hf1 & Hfb & _).
pose proof (dims_g_rng _ _ Rd) as (Rw & Rh).
destruct Hgbp as (_ & (pC & nC & HinC & HC1 & HC2)). cbn [hs cstate s_L s_A s_mem s_md h_A h_L] in HinC, HC1, HC2.
pose proof (mr_blocks B (aa_MR API) (aa_laws API) L A (ms_mem ms) md pC nC 0 HMR HinC ltac:(lia)) as (_ & BC1 & BC2 & _).
pose proof YM05.alloc_ceiling_val as ACV.
unfold Canon.DecCanonGp.guard_conds. unfold Canon.DecCanon.dimg_chk in Hd.
destruct (sr_get (ss_regs ss) 10) as [ | bc oc | | | | | | | | | ] eqn:R10; try (cbn; exact I); try discriminate.
destruct (cval_at (ss_mem ss) (Some bc) (oc + 112) 4) as [wv|] eqn:Cw; [|cbn; exact I].
destruct (cval_at (ss_mem ss) (Some bc) (oc + 116) 4) as [hv|] eqn:Ch; [|cbn; exact I].
destruct (DIMS E (ss_facts ss) wv hv HGf Hd) as (Uw & Uh).
assert (Abc : (bc < k)%nat) by (pose proof (sr_get_atoms k _ 10%bv RAL) as Q; change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10) in Q; rewrite R10 in Q; cbn [sv_atoms_lt] in Q; apply Nat.ltb_lt in Q; exact Q).
assert (Pc : c = (base_val E (Some bc) + oc) mod 2 ^ 64).
{ rewrite Ec, (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite R10. exact (ptr_den E (SOff bc oc) (Some bc) oc eq_refl). }
assert (Ew : U E wv = w) by exact (cell_val E (ms_mem ms) (ss_mem ss) bc oc 112 wv c w HM Cw Pc Hw ltac:(lia) Uw).
assert (Eh : U E hv = ht) by exact (cell_val E (ms_mem ms) (ss_mem ss) bc oc 116 hv c ht HM Ch Pc Hh ltac:(lia) Uh).
assert (Ectx : bv_unsigned (sv_denot E' (SOff bc oc)) = c).
{ rewrite (sv_denot_agree k E E' (SOff bc oc) HA ltac:(cbn [sv_atoms_lt]; apply Nat.ltb_lt; exact Abc)).
  rewrite Pc. exact (ptr_den E (SOff bc oc) (Some bc) oc eq_refl). }
assert (Ewv : bv_unsigned (sv_denot E' wv) = w).
{ rewrite (sv_denot_agree k E E' wv HA (cval_at_atoms k _ _ _ _ _ MAL0 Cw)). exact Ew. }
assert (Ehv : bv_unsigned (sv_denot E' hv) = ht).
{ rewrite (sv_denot_agree k E E' hv HA (cval_at_atoms k _ _ _ _ _ MAL0 Ch)). exact Eh. }
cbn [conds_ok]. split; [|split; [|exact I]].
- apply (ltu_guard E' bc oc wv c w Ectx Ewv W1). clear - HC2 BC2 ACV Rw W1. destruct ACV as [ACV _]. lia.
- apply (ltu_guard E' bc oc hv c ht Ectx Ehv H1). clear - HC2 BC2 ACV Rh H1. destruct ACV as [ACV _]. lia.
Qed.
(* the three guarded canonical sites: GUARD' discharged for any decoder record whose rule is pp *)
Corollary guard_tokP : forall D disc, GUARDp (Canon.DecCanon.NC_tokK pp disc) (Canon.CanonV.c_ok D disc).
Proof.
intros D disc. apply guard_okP.
- intros ss gs k H. cbn [a_z Canon.DecCanon.NC_tokK Canon.DecCanon.wrap_extraK zs_chk] in H. apply andb_prop in H as [_ H].
  unfold Canon.DecCanon.cok_extraK in H. repeat rewrite andb_true_iff in H. destruct H as (((SSA & _) & _) & _). exact SSA.
- intros h c f g p sz w ht d h' r (H & _). unfold Canon.CanonV.c_okc in H. destruct H as (W & Ht & _). split; assumption.
Qed.
Corollary guard_heldP : forall D, GUARDp (Canon.DecCanon.NC_hugeK pp) (Canon.CanonV.c_held D).
Proof.
intros D. apply guard_okP.
- intros ss gs k H. cbn [a_z Canon.DecCanon.NC_hugeK Canon.DecCanon.wrap_extraK zs_chk] in H. apply andb_prop in H as [_ H].
  unfold Canon.DecCanon.cok_extraK in H. repeat rewrite andb_true_iff in H. destruct H as (((SSA & _) & _) & _). exact SSA.
- intros h c f g p sz w ht d h' r H. unfold Canon.CanonV.c_held in H. destruct H as (W & Ht & _). split; assumption.
Qed.
End gd.
End NativeWorldImage.
