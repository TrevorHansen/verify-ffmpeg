(* LibTableD: PROVED: lib_tail_closed, table_head_closed, table_head_closed_Gp, table_closedX_Gp_d, table_closedX3_Gp_d (callee contracts discharged by the root modules; premises desc_chk p = true, HDI, decode head or canon_closedX(3)_Gp facts).
   Content: the library tail CLOSED: callee contracts discharged by the root's own RsuNull / RsUn-Fr-FreeChain / MvRef
   proofs and the descriptor check desc_chk p (vm_compute; what a decoder author supplies, with HDI).
   table_closedX3_Gp_d: the same from the revision-3 closure canon_closedX3_Gp.
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/LibTableD.v (logical NativeWorld.Exp.Canon.LibTableD); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).
   Stage D of revision 3 (runs/sets-rev3b, B068 link 2): source runs/sets-rev3/canon/src/lib/LibTableD.v.in, written by
   runs/sets-rev3/canon/scripts/edit_lib.py from the candidate runs/lib-rules2/templates/LibTableD.v.in (job lib-rules2;
   scratch modules of runs/cljr-control-root/theories/LibRules).  No Admitted / Axiom; assumptions: Rocq
   primitives, Classical_Prop.classic, FunctionalExtensionality.functional_extensionality_dep (the latter two
   only through the root allocator proofs). *)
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
From NativeWorld.Exp.Canon Require Import OkHelpP OkAdP ChkP GuardP.
Require NativeWorld.Exp.Canon.DecCanonGp NativeWorld.Exp.Canon.CanonWG NativeWorld.Exp.Canon.GuardP.
Require NativeWorld.Exp.Canon.PreP NativeWorld.Exp.Canon.CanonGp NativeWorld.Exp.Canon.DecCanonX.
From Stdlib Require Import FunctionalExtensionality.
(* =====================================================================================================================
   CanonWX (runs/canon-widen design, rebased onto the corrected template in runs/canon-template3): the optional
   decoder-chosen check (G-inv) over the canonical tables, unguarded AND guarded.

   Design: the soundness statement mruleL_okGQ fixes the driver invariant InvL and the table reads memory only
   through its checks, so a decoder invariant Dinv (footprint Dfp) can reach the decoder's precondition only through
   a CHECK over the walker's symbolic call state.  G-inv is therefore
     (1) an optional executable check x (DecCanonX.DEC_CANONX p X / DEC_CANONX_Gp p X; X = None IS the narrow
         table by conversion, so every narrow instance is unchanged);
     (2) the decoder fact XCHK: at an InvL state whose check x passes, Dinv holds of the call heap and arguments,
         and Dfp lies below the allocator ceiling and off errno;
     (3) the widened reverse facts PRERX (cpreF /\ Dinv -> decoder pre) and FPRX (decoder footprint inside the
         canonical one \/ Dfp), turned into the table's precondition obligation ONCE, generically (pre_okR_widen,
         canon_preX): PreP's canon_preP is applied unchanged to the canonical contract Scan;
     (4) re-establishment needs no adapter premise: for a read-only Dinv it follows from the canonical outcome
         vocabulary (dinv_frame; dinv_frame_live when Dinv also states liveness of its footprint), and on a walk it is
         the check re-run at the next call.
   Composition with the guard (canon_soundX_Gp): every guarded arm's check is the unguarded arm's check plus the
   record's dims check (CanonGp.arm_guardAp), and x is conjoined outside both; all three checks are pure functions of
   the same call state, and the guard's two conditions are post-state facts that no check reads.  Hence no ordering
   constraint: the widened guarded precondition obligation follows from the widened unguarded one arm by arm.
   ===================================================================================================================== *)
Require NativeWorld.Exp.Canon.DecCanonLibU NativeWorld.Exp.Canon.LibRsuNull NativeWorld.Exp.Canon.LibRsu NativeWorld.Exp.Canon.LibMv NativeWorld.Exp.Canon.LibCrop.
Require NativeWorld.ZERO12V.Codec.Link.RsuNull NativeWorld.ZERO12V.Codec.Alloc.RsUn NativeWorld.ZERO12V.Codec.Link.MvRef.
Require NativeWorld.Exp.LibRulesEnt NativeWorld.Exp.CropEnt NativeWorld.Exp.Canon.DecCanonX NativeWorld.Exp.Canon.CanonWX.
From NativeWorld.Exp Require Import DrvJCGDefs DrvJCGSound.
From NativeWorld.Exp.Canon Require Import RuleQ.

Local Notation Q4 := NativeWorld.ZERO12V.Codec.Link.Dec4Room.Q4 (only parsing).

Require NativeWorld.Exp.Canon.LibTable NativeWorld.Exp.Canon.LibCropC NativeWorld.Exp.Canon.LibCropD.
Require NativeWorld.ZERO12V.Codec.Link.RsuNull NativeWorld.ZERO12V.Codec.Link.MvRef NativeWorld.ZERO12V.Codec.Alloc.RsUn.
Require NativeWorld.ZERO12V.Codec.Alloc.FreeChain NativeWorld.ZERO12V.Codec.Alloc.Fr.
Require NativeWorld.Lib.ZAllocator NativeWorld.Exp.VnWire.

(* the descriptor check an author supplies (a computation) *)
Definition desc_chk (p : NativeWorld.Exp.Canon.DecCanon.canon_p) : bool :=
  Z.leb 0 (NativeWorld.Exp.Canon.DecCanon.cp_fmt p) && Z.ltb (NativeWorld.Exp.Canon.DecCanon.cp_fmt p) NativeWorld.Exp.Canon.LibCropD.PIX_FMT_NB &&
  Z.eqb (NativeWorld.Exp.Canon.DecCanon.cp_desc p) (NativeWorld.Exp.Canon.LibCropD.desc_of (NativeWorld.Exp.Canon.DecCanon.cp_fmt p)) &&
  NativeWorld.Exp.Canon.LibCropD.desc_okb (NativeWorld.Exp.Canon.LibCropD.dbytes (NativeWorld.Exp.Canon.DecCanon.cp_desc p)).

Section TD. Context {rc : RunCeil}.
Local Notation API := (TAPI rc) (only parsing).
Local Notation AXr := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) (only parsing).
Definition l_rsu0 := NativeWorld.ZERO12V.Codec.Link.RsuNull.rsu_null_holds API AXr (@NativeWorld.Exp.Canon.LibRsuNull.rsu_ERRNO_LOW _ rc).
Definition l_rsu1 :=
  NativeWorld.ZERO12V.Codec.Alloc.RsUn.av_refstruct_unref1_holds API AXr
    (NativeWorld.ZERO12V.Codec.Alloc.Fr.av_free2_holds API
       (NativeWorld.ZERO12V.Codec.Alloc.FreeChain.free2_holds API (@NativeWorld.Exp.Canon.LibRsu.rsu_IMG_64 native_image_ctx))).
Definition l_mv := NativeWorld.ZERO12V.Codec.Link.MvRef.mvref_holds API AXr (@NativeWorld.Exp.Canon.LibRsuNull.rsu_ERRNO_LOW _ rc).
Variable p : NativeWorld.Exp.Canon.DecCanon.canon_p.
Hypothesis HCHK : desc_chk p = true.
Hypothesis HDI : forall i, 0 <= i < 112 -> in_img B (NativeWorld.Exp.Canon.DecCanon.cp_desc p + i).
Lemma desc_chk_parts : 0 <= NativeWorld.Exp.Canon.DecCanon.cp_fmt p < NativeWorld.Exp.Canon.LibCropD.PIX_FMT_NB /\ NativeWorld.Exp.Canon.DecCanon.cp_desc p = NativeWorld.Exp.Canon.LibCropD.desc_of (NativeWorld.Exp.Canon.DecCanon.cp_fmt p) /\ NativeWorld.Exp.Canon.LibCropD.desc_okb (NativeWorld.Exp.Canon.LibCropD.dbytes
    (NativeWorld.Exp.Canon.LibCropD.desc_of (NativeWorld.Exp.Canon.DecCanon.cp_fmt p))) = true.
Proof.
pose proof HCHK as H. unfold desc_chk in H.
apply andb_prop in H as [H C4]. apply andb_prop in H as [H C3]. apply andb_prop in H as [C1 C2].
apply Z.leb_le in C1. apply Z.ltb_lt in C2. apply Z.eqb_eq in C3. rewrite C3 in C4.
split; [lia|]. split; [exact C3 | exact C4].
Qed.
Lemma l_crop : s_holds API (NativeWorld.Exp.Canon.LibCrop.S_cropP (NativeWorld.Exp.Canon.DecCanon.cp_fmt p) (NativeWorld.Exp.Canon.DecCanon.cp_desc p))
  NativeWorld.Exp.CropEnt.CR_ENTRY.
Proof.
destruct desc_chk_parts as (Hf & Hd & Ho). rewrite Hd.
exact (NativeWorld.Exp.Canon.LibCropD.crop_desc_holds API AXr (@NativeWorld.Exp.Canon.LibRsuNull.rsu_ERRNO_LOW _ rc) _ Hf Ho).
Qed.
Lemma l_hf : 0 <= NativeWorld.Exp.Canon.DecCanon.cp_fmt p < 2 ^ 32.
Proof. destruct desc_chk_parts as (Hf & _ & _). unfold NativeWorld.Exp.Canon.LibCropD.PIX_FMT_NB in Hf. lia. Qed.

Theorem lib_tail_closed : forall Q,
  Forall2 (fun Rs g0 => mruleL_okGQ Q API g0 Rs) [[NativeWorld.Exp.Canon.DecCanonLibU.R4_rsu]; [NativeWorld.Exp.Canon.DecCanonLibU.R3_mvref]; [NativeWorld.Exp.Canon.DecCanonLibU.R3_crop p]] [0; 0; 0]%nat.
Proof. exact (NativeWorld.Exp.Canon.LibTable.lib_tail_sound p l_rsu0 l_rsu1 l_mv l_crop l_hf HDI). Qed.
Theorem table_head_closed : forall X,
  mruleL_okGQ Q4 API (NativeWorld.Exp.Canon.DecCanon.CANON_GROW p) (NativeWorld.Exp.Canon.DecCanonX.DEC_CANONX p X) ->
  Forall2 (fun Rs g0 => mruleL_okGQ Q4 API g0 Rs) (NativeWorld.Exp.Canon.LibTable.RULES_CANONX p X) (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON p).
Proof. exact (NativeWorld.Exp.Canon.LibTable.table_sound p l_rsu0 l_rsu1 l_mv l_crop l_hf HDI). Qed.
Theorem table_head_closed_Gp : forall X,
  mruleL_okGQ Q4 API (NativeWorld.Exp.Canon.DecCanon.CANON_GROW p) (NativeWorld.Exp.Canon.DecCanonX.DEC_CANONX_Gp p X) ->
  Forall2 (fun Rs g0 => mruleL_okGQ Q4 API g0 Rs) (NativeWorld.Exp.Canon.LibTable.RULES_CANONX_Gp p X) (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON p).
Proof. exact (NativeWorld.Exp.Canon.LibTable.table_sound_Gp p l_rsu0 l_rsu1 l_mv l_crop l_hf HDI). Qed.
End TD.

Section TXD. Context {rc : RunCeil}.
Local Notation API := (TAPI rc) (only parsing).
Variables (PC STKd PAD DESC GBS : Z) (IMG : list (Z * Z)) (DIMS : facts -> sv -> sv -> bool).
Local Notation pK := (NativeWorld.Exp.Canon.DecCanon.CanonP PC STKd NativeWorld.Exp.Canon.Params.FMT NativeWorld.Exp.Canon.Params.CODEC PAD 3 IMG DESC DIMS) (only parsing).
Variable Sd : scontract Args8.
Variable x : NativeWorld.Exp.Canon.DecCanonX.xchk.
Variables (Dinv : hstate -> Args8 -> Prop) (Dfp : hstate -> Args8 -> Z -> Prop).
Hypothesis HSTK : sc_stk Sd = STKd.
Hypothesis STKR : 0 <= STKd.
Hypothesis PADR : 0 <= PAD < 2 ^ 31.
Hypothesis ARGS : sc_a Sd = (fun a : Args8 => let '(c, f, g, p, _, _, _, _) := a in [c; f; g; p]).
Hypothesis NOEXIT : forall h a h' y, ~ sc_exit Sd h a h' y.
Hypothesis IMGV : IMG = [(NativeWorld.Exp.Canon.Params.PIXDESC, 112); (NativeWorld.Exp.Canon.Params.AL_JT, 4)].
Hypothesis DIMSV : forall E G w h, facts_ok E G -> DIMS G w h = true -> NativeWorld.Exp.Canon.OkHelpP.dims_g (U E w) (U E h).
Hypothesis FPRX : forall h a y, sc_fp Sd h a y -> NativeWorld.Exp.Canon.CanonWX.canon_fp PAD h a y \/ Dfp h a y.
Hypothesis PRERX : forall h a, NativeWorld.Exp.Canon.PreP.cpreF PAD GBS h a -> Dinv h a -> sc_pre Sd h a.
Hypothesis XCHK : forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k a,
  NativeWorld.Exp.DrvLRSound.InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (NativeWorld.Exp.Drv6S1.gbx E gs) k -> x ss gs k = true ->
  NativeWorld.Exp.Canon.CanonV.Gc E ss ms md L A gs k a ->
  Dinv (HS L A (ms_mem ms) md) a /\
  (forall y, Dfp (HS L A (ms_mem ms) md) a y -> y < alloc_ceiling /\ ~ (errno_addr B <= y < errno_addr B + 4)).
Hypothesis HDI : forall i, 0 <= i < 112 -> in_img B (DESC + i).
Hypothesis PREV : forall h a, sc_pre Sd h a -> NativeWorld.Exp.Canon.OkAdP.cpre PAD h a.

Hypothesis HDESC : desc_chk pK = true.
Theorem table_closedX_Gp_d : forall D, NativeWorld.Exp.Canon.CanonV.dc_p D = pK ->
  s_holds API Sd PC -> NativeWorld.Exp.Canon.CanonWG.COVER D Sd ->
  NativeWorld.Exp.Canon.CanonV.CANON_HELD D Sd -> NativeWorld.Exp.Canon.CanonV.CANON_OK D Sd false ->
  NativeWorld.Exp.Canon.CanonV.CANON_OK D Sd true ->
  Forall2 (fun Rs g0 => mruleL_okGQ Q4 API g0 Rs) (NativeWorld.Exp.Canon.LibTable.RULES_CANONX_Gp pK (Some x)) (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON pK).
Proof.
intros D HD SH CV AH A4 A5. apply (table_head_closed_Gp pK HDESC HDI).
exact (NativeWorld.Exp.Canon.CanonWX.canon_closedX_Gp PC STKd PAD DESC GBS IMG DIMS Sd x Dinv Dfp HSTK STKR PADR ARGS NOEXIT
         IMGV DIMSV FPRX PRERX XCHK D HD PREV SH CV AH A4 A5).
Qed.
End TXD.

(* Revision 3 (runs/sets-rev3b, stage D): the same closure from the hardened decode-rule closure
   CanonWX.canon_closedX3_Gp: precondition adapter over cpreF3 (heap endpoints below the run's allocator ceiling),
   decoder facts Dinv / Dfp over the four linked fields lnk4 a = (c, f, g, p).  table_closedX_Gp_d above is kept. *)
Section TXD3. Context {rc : RunCeil}.
Local Notation API := (TAPI rc) (only parsing).
Variables (PC STKd PAD DESC GBS : Z) (IMG : list (Z * Z)) (DIMS : facts -> sv -> sv -> bool).
Local Notation pK := (NativeWorld.Exp.Canon.DecCanon.CanonP PC STKd NativeWorld.Exp.Canon.Params.FMT NativeWorld.Exp.Canon.Params.CODEC PAD 3 IMG DESC DIMS) (only parsing).
Variable Sd : scontract Args8.
Variable x : NativeWorld.Exp.Canon.DecCanonX.xchk.
Variables (Dinv : hstate -> Z * Z * Z * Z -> Prop) (Dfp : hstate -> Z * Z * Z * Z -> Z -> Prop).
Hypothesis HSTK : sc_stk Sd = STKd.
Hypothesis STKR : 0 <= STKd.
Hypothesis PADR : 0 <= PAD < 2 ^ 31.
Hypothesis ARGS : sc_a Sd = (fun a : Args8 => let '(c, f, g, p, _, _, _, _) := a in [c; f; g; p]).
Hypothesis NOEXIT : forall h a h' y, ~ sc_exit Sd h a h' y.
Hypothesis IMGV : IMG = [(NativeWorld.Exp.Canon.Params.PIXDESC, 112); (NativeWorld.Exp.Canon.Params.AL_JT, 4)].
Hypothesis DIMSV : forall E G w h, facts_ok E G -> DIMS G w h = true -> NativeWorld.Exp.Canon.OkHelpP.dims_g (U E w) (U E h).
Hypothesis FPRX3 : forall h a y, sc_fp Sd h a y ->
  NativeWorld.Exp.Canon.CanonWX.canon_fp PAD h a y \/ Dfp h (NativeWorld.Exp.Canon.CanonWX.lnk4 a) y.
Hypothesis PRERX3 : forall h a, NativeWorld.Exp.Canon.PreP.cpreF3 PAD GBS h a ->
  Dinv h (NativeWorld.Exp.Canon.CanonWX.lnk4 a) -> sc_pre Sd h a.
Hypothesis XCHK3 : forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k a,
  NativeWorld.Exp.DrvLRSound.InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (NativeWorld.Exp.Drv6S1.gbx E gs) k -> x ss gs k = true ->
  NativeWorld.Exp.Canon.CanonV.Gc E ss ms md L A gs k a ->
  Dinv (HS L A (ms_mem ms) md) (NativeWorld.Exp.Canon.CanonWX.lnk4 a) /\
  (forall y, Dfp (HS L A (ms_mem ms) md) (NativeWorld.Exp.Canon.CanonWX.lnk4 a) y ->
     y < alloc_ceiling /\ ~ (errno_addr B <= y < errno_addr B + 4)).
Hypothesis HDI : forall i, 0 <= i < 112 -> in_img B (DESC + i).
Hypothesis PREV : forall h a, sc_pre Sd h a -> NativeWorld.Exp.Canon.OkAdP.cpre PAD h a.

Hypothesis HDESC : desc_chk pK = true.
Theorem table_closedX3_Gp_d : forall D, NativeWorld.Exp.Canon.CanonV.dc_p D = pK ->
  s_holds API Sd PC -> NativeWorld.Exp.Canon.CanonWG.COVER D Sd ->
  NativeWorld.Exp.Canon.CanonV.CANON_HELD D Sd -> NativeWorld.Exp.Canon.CanonV.CANON_OK D Sd false ->
  NativeWorld.Exp.Canon.CanonV.CANON_OK D Sd true ->
  Forall2 (fun Rs g0 => mruleL_okGQ Q4 API g0 Rs) (NativeWorld.Exp.Canon.LibTable.RULES_CANONX_Gp pK (Some x)) (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON pK).
Proof.
intros D HD SH CV AH A4 A5. apply (table_head_closed_Gp pK HDESC HDI).
exact (NativeWorld.Exp.Canon.CanonWX.canon_closedX3_Gp PC STKd PAD DESC GBS IMG DIMS Sd x Dinv Dfp HSTK STKR PADR ARGS NOEXIT
         IMGV DIMSV FPRX3 PRERX3 XCHK3 D HD PREV SH CV AH A4 A5).
Qed.
End TXD3.
End NativeWorldImage.
