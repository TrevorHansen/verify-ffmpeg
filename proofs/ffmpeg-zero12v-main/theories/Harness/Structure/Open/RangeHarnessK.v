(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* zero12v-pipe3 SCRATCH (B155 link 3; PLAYBOOK rule 9): ported from runs/aura2-walks2-root/theories/Harness/Structure/Open/RangeHarnessK.v by the installed
   retarget_decoder_next.py --add (tag Aura2=ZERO12V; literal decisions runs/zero12v-pipe3/port/a2-z12-decisions2.json) and
   runs/zero12v-pipe3/scripts/fix_names.py (AURA2 rule-table modules -> Codec.Rule.Z12Check / Z12Inst; a2_ -> z12_).  Run
   names 'zero12v-skel*', 'zero12v-walks*', 'zero12v-entry*' in the comments below are AURA2's runs (aura2-...), renamed by
   the tag pass; AURA2 job / certificate names in comments describe AURA2's data, not ZERO12V's. *)
(* ZERO12VDrvUC (2026-11-22, runs/zero12v-huge): the bridge from the closed ZERO12V rule table to the walks.  Header from DrvUCljr. *)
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

From NativeWorld.Exp Require Import DrvJCDefs.
From Exp Require SmallMapBudget.
From NativeWorld.Exp Require Import DrvJCSound DrvJCGDefs.
From NativeWorld.Exp Require Import DrvJCGSound.
From NativeWorld.Exp Require Import DrvJCGSoundQ DrvJCHead DrvJCX DrvJCXT GhostRen.

From NativeWorld.Exp Require Import DrvU.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VDrvUC.
From NativeWorld.ZERO12V.Codec.Link Require Dec4Room.
Require NativeWorld.ZERO12V.Codec.Rule.Z12Check NativeWorld.ZERO12V.Codec.Rule.Z12Check NativeWorld.Exp.Canon.DecCanonLibU.
Local Notation TAPI rc := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
From Skel Require Import SkCut.
From NativeWorld.VSkel Require Import VsBridgeA.
Local Notation GoodV := (@VsBridgeA.GoodV native_image_ctx) (only parsing).
From NativeWorld.VSkel Require Import VsBridge ZERO12VPieceC.
Local Notation ILB := (@VsBridge.ILB native_image_ctx) (only parsing).
From NativeWorld.VSkel Require Import ZERO12VSkelU.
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
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YI14.
From NativeWorld.Exp Require Import DrvPSound DrvPEnt DrvPEntOk LeafEnt LeafDefs.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YM05 YO10 YI16 YK02 YK0o YK0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YP08.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YN03.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YI14 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require YN2e.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmSiteA DrvDefs DrvGen DrvSound Drv2PmSite Drv2Defs Drv2Sound LeafWr LeafRel LeafDefs LeafSound.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import LeafEnt DrvPDefs DrvPPay DrvPEnt.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound DrvPEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW DrvLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKLeaf.
From Exp Require Bal7a.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import VnEnt VnEntOk.
From Exp Require Import ResA ReaAllocRealloc ReaAllocReallocOK ReaRes RnBig1 Bal2 Bal3 Bal4a Bal5c Bal6b Bal7a Bal7b Bal7i Bal7j DrvBRes.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer Require Statements.
From NativeWorld.Lib.Reusable Require Import YL1a YL1c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import ZShape.
From NativeWorld.Lib Require Import ZComplete ZAllocator ZNet.
From NativeWorld.Exp Require Import VnWire LeafEnt.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import CfgDefs DrvJ2Defs DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From Exp Require Import ResA ReaAllocRealloc ReaAllocReallocOK ReaRes RnBig1 Bal2 Bal3 Bal4a Bal5c Bal6b Bal7a Bal7b Bal7i Bal7j DrvBRes.
From NativeWorld.Exp Require Import DrvBDefs.
From Skel Require Import SkCut.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge.
From NativeWorld.Exp Require Import DrvJ2Ent DrvJ2EntOk DrvJ2LDefs DrvJCDefs DrvJCSound.
From NativeWorld.Exp Require Import DrvJCGDefs.

From NativeWorld.Exp Require Import VnEnt VnEntOk VnLRLeaf DrvKLeaf ZERO12VEntJ ZERO12VHI ZERO12VNetStart VnWire DrvJ2EntOk DrvJ2LDefs.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VTop ZERO12VClasses.
Require Import NativeWorld.VSkel.ZERO12VCutGraph NativeWorld.VSkel.ZERO12VCutGraphK.
Local Notation l_bytes4 := (@NativeWorld.Exp.LeafEnt.l_bytes4 native_image_ctx) (only parsing).
Local Notation l_chunk_cval := (@NativeWorld.Exp.LeafEnt.l_chunk_cval native_image_ctx) (only parsing).
Local Notation leafP_K := (@NativeWorld.Exp.DrvKLeaf.leafP_K native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
Import ListNotations. Open Scope Z_scope.
From NativeWorld.VSkel Require Import ZERO12VHarnessFacts.
From ProofKit.Reusable Require Import YO0c.
Lemma conds_ok_In2 : forall E l c, conds_ok E l -> In c l -> acond_ok E c.
Proof. intros E l c. induction l as [|x l IH]; cbn; [tauto|]. intros [H1 H2] [<-|Hin]; [exact H1 | exact (IH H2 Hin)]. Qed.
Lemma ne_refuted_sound : forall E G, facts_ok E G -> ne_refuted G = true -> False.
Proof.
intros E [fa cs al] (_ & HC & _) H. unfold ne_refuted in H; cbn [f_conds] in H, HC.
destruct cs as [|c rest]; [discriminate|]. destruct HC as [Hc Hr].
destruct c as [cc ca cb]; cbn [ac_c ac_a ac_b] in *. destruct cc; try discriminate.
apply existsb_exists in H as ([dc da db] & Hin & Hd). unfold is_ne_of in Hd; cbn [ac_c ac_a ac_b] in Hd.
destruct dc; try discriminate. apply andb_prop in Hd as [Ha Hb]. apply sv_eqb_eq in Ha. apply sv_eqb_eq in Hb. subst da db.
pose proof (conds_ok_In2 E rest _ Hr Hin) as Hd. unfold acond_ok in Hc, Hd; cbn [ac_c ac_a ac_b] in Hc, Hd.
rewrite branch_eq in Hc. rewrite branch_ne in Hd. rewrite Hc in Hd. discriminate.
Qed.
Section H. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Local Notation API := (TAPI rc) (only parsing).
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.
Theorem zero12v_harness_piece_rangeK : forall (xs xs1:list Z) (cs:list acond) (Mh:nat),
  forall L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 lo hi (K : lleaf -> TSet),
  lib_pre_x (LS:=LS) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b' ->
  RK 8000 (2^28+8192) 2 A0 0 -> (forall A, RK 8000 (2^28+8192) 2 A 0 -> res_ok A (lib_delta n b)) ->
  frm_zero fp_csr -> lo <= n <= hi -> ((lo=0 /\ hi=1024 /\ n=1024) \/ (1025<=lo /\ hi<=2^28)) ->
  conditions_hold (l_envJ regs0 fp_regs v40 v41 v43 pl p) cs ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (AX_reset_cpu_flags_default_cpu_flags + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (AX_cpu_flags + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk L_CADDR (CVal 8 c0))) ->
  chunk_ok zsegs (l_envJ regs0 fp_regs v40 v41 v43 pl p) mem0 0 (mkChunk AX_av_log_level (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  (Mh <= 48)%nat -> room (SmallMapBudget.bnd_small (2+Mh) 8000 (2^28+8192) 6) (2^28+64) ->
  forall (HS : list (sstate * nat * list (nat * sv))) (cpre : certC),
  (* the entry verdict: from the entry state to the heads (ZERO12V: tracked limit 30, the entry jobs' MG; heads at a parameter Mh <= 48 with its room fact: 45 for the held loops, 30 for the small body) *)
  driveC_ok true leafJ 64 128 (2^28+64) xs 8 NativeWorld.ZERO12V.Codec.Rule.Z12Check.RULES_Z12X 30 (map tj HS) cpre (retain_conds (p_entryJ V_RELRO lo hi c0 lvl) cs) NativeWorld.Exp.DrvGen.K0 [] = true ->
  sideCG (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON NativeWorld.ZERO12V.Codec.Rule.Z12Check.p_z12) 30 cpre [] ->
  (* the head verdicts: head i, with the heads before it as outer targets *)
  (forall i P Kh G, nth_error HS i = Some (P, Kh, G) -> (KLR <= Kh)%nat /\ exists c : certC,
     driveC_ok true leafJ 64 128 (2^28+64) xs1 8 NativeWorld.ZERO12V.Codec.Rule.Z12Check.RULES_Z12X Mh [] c P Kh G = true /\ sideCG (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON NativeWorld.ZERO12V.Codec.Rule.Z12Check.p_z12) Mh c G) ->
  vnull_K_okK (LS:=LS) API 8000 (2^28+8192) 2 L0 A0 regs0 mem0 md0 p n b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros xs xs1 cs Mh L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 lo hi K HP HPa HRK0 RESF Hf Hn Hrng Hconds HR R40 R41 B40 B41 Hc Hl HW4 HMh ROOMH HS cpre Vpre Spre VH HK.
set (E0 := l_envJ regs0 fp_regs v40 v41 v43 pl p) in *.
assert (Start : Inv API E0 (p_entryJ V_RELRO lo hi c0 lvl) (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0 L0 A0 [] DrvGen.K0 /\ st_init_done A0 = true /\ PayloadInv E0 L0 A0 mem0 [] /\ cfg_ed (ed E0) /\ bv_unsigned (ew E0 0) = spZ regs0 /\ (forall reg, In reg L_SAVED -> sv_denot E0 (nth (Z.to_nat reg) l_regs0 (SLit 0)) = getr regs0 (Z_to_bv 5 reg))).
{ destruct Hrng as [(-> & -> & Hnlim)|(Hlo & Hhi)].
  - destruct (ZERO12VEntJ.entry_invJS API TABS L0 A0 regs0 mem0 md0 p n pl b' c0 lvl v40 v41 v43 0 1024 HPa Hf Hn ltac:(lia) ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (I0 & I1 & I2 & I3 & I4).
    split; [exact I0|]. split;[exact I1|]. split;[exact I2|]. split;[|split; assumption]. apply cfg_ed_at_1024. destruct HP as [_ [Hlen _]]. lia.
  - exact (entry_invJ_gen API TABS L0 A0 regs0 mem0 md0 p n pl b' c0 lvl v40 v41 v43 lo hi HPa Hf Hn Hlo Hhi HR R40 R41 B40 B41 Hc Hl). }
destruct Start as (HI & Hid & HPay & Hcfg & Hsp0 & Hsv).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p n pl b lo hi c0 lvl E0 HP Hsp0) as HRel.
set (T := K (LL 0 (m_fs md0) [])).
set (IL := ILB API E0 mem0 md0 L0 A0 [] LIB_STACK).
set (RKs := RKsB 8000 (2^28+8192) 2).
assert (LEAFK : forall k gs ss E ms md L A, leafJ k gs ss = true -> IL E ss ms md L A (gbx E gs) k ->
  RKs A gs -> realizes zsegs (mkCfg ms md) T).
{ intros k gs ss E ms md L A H HI' HR'. destruct (orb_prop _ _ H) as [H1 | H2].
  - exact (leafP_K API 8000 (2^28+8192) 2 L0 A0 regs0 mem0 md0 p n pl b E0 K HP Hsp0 Hsv HW4 RESF HK k gs ss E ms md L A H1 HI' HR').
  - exfalso. exact (ne_refuted_sound E _ (Inv2_factsU API _ _ _ _ _ _ _ _ (proj1 (proj1 HI'))) H2). }
set (w0 := (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0, (L0, A0)) : Wd).
destruct zero12v_walk_numeric as (_ & HLN & _ & _ & _ & ROOM30).
apply (zero12v_cut_graphK AX PMRA TABS RN true 64 128 (2^28+64) xs xs1 8 30 Mh E0 mem0 md0 L0 A0 [] LIB_STACK T leafJ ltac:(clear; lia) HMh HLN ROOM30 ROOMH Hcfg LEAFK HS (retain_conds (p_entryJ V_RELRO lo hi c0 lvl) cs) DrvGen.K0 cpre w0); try assumption.
exists E0, (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)), md0. split;[reflexivity|]. split;[reflexivity|]. split.
- apply InvL_retain_conds; [|exact Hconds].
  split; [split; [split; [exact HI|exact Hid]|exact HPay]|].
  split;[exact HRel|]. split;[intros n0 _;reflexivity|]. split;[unfold KLR,DrvGen.K0;lia|]. cbn [gbx map length]. change (snd (snd w0)) with A0. lia.
- split;[exact HRK0| unfold KLR,DrvGen.K0;lia].
Qed.
End H.
End NativeWorldImage.
