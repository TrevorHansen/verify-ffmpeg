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
Require NativeWorld.Exp.DrvFRel.
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvFSound.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Cfg.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2EntOk.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJ2Sound.
Require NativeWorld.Exp.DrvKLeaf.
Require NativeWorld.Exp.DrvKSound.
Require NativeWorld.Exp.DrvKSoundW.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLRSoundW.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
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
Require NativeWorld.Exp.DrvWSound.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.JoinSound.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.LeafEnt.
Require NativeWorld.Exp.LeafPost.
Require NativeWorld.Exp.LeafRel.
Require NativeWorld.Exp.LeafSite.
Require NativeWorld.Exp.LeafSound.
Require NativeWorld.Exp.LeafWr.
Require NativeWorld.Exp.LinDrv.
Require NativeWorld.Exp.Mset0.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.PostK.
Require NativeWorld.Exp.ReaSite.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FgDefs.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YL1b.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HS0 := (@NativeWorld.Lib.Reusable.YN08.HS0 native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation MR_after := (@NativeWorld.FnPc.FnChl.MR_after native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_out := (@NativeWorld.FnPc.FnForm.fc_out native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation fg_all := (@NativeWorld.FnPc.FgDefs.fg_all native_image_ctx) (only parsing).
Local Notation fg_auto := (@NativeWorld.FnPc.FgDefs.fg_auto native_image_ctx) (only parsing).
Local Notation fg_walk := (@NativeWorld.FnPc.FgDefs.fg_walk native_image_ctx) (only parsing).
Local Notation h_st_ok := (@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation keepr_ok := (@NativeWorld.FnPc.FnBase.keepr_ok native_image_ctx) (only parsing).
Local Notation leaf_ok := (@NativeWorld.Lib.Reusable.YN1w.leaf_ok native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
Local Notation ret_step := (@NativeWorld.FnPc.FnChl.ret_step native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation run_stopsU_sound := (@NativeWorld.Exp.DrvWSound.run_stopsU_sound native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2b.
From NativeWorld.Exp Require Import DrvRDefs DrvRSound.
From NativeWorld.Exp Require Import Mset0 Mset1 RnBig0.
From Exp Require Import RnBig1.
From NativeWorld.Exp Require Import AlBig4 AlBig7 Drv5Defs Drv5Lem Drv5Site Drv5Sound DrvLSite.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14.
From NativeWorld.Exp Require Import DrvPSound DrvPEnt VnEnt VnEntOk LeafEnt LeafDefs.
From Stdlib Require Import ZArith NArith List Lia Bool Classical_Prop.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YM05 YO10 YI16 YK02 YK0o YK0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YP08.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2e.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmSiteA DrvDefs DrvGen DrvSound Drv2PmSite Drv2Defs Drv2Sound LeafWr LeafRel LeafDefs LeafSound.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import LeafEnt DrvPDefs DrvPPay DrvPEnt.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound VnEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW VnLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKSound DrvKSoundW DrvKLeaf.
From Exp Require Import DrvKNum.
From Exp Require Bal7a.
From Exp Require Import ResB.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg DrvJ2Sound DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From ProofKit.Reusable Require Import YO0c.
From NativeWorld.Exp Require DrvKSound DrvKSoundW DrvLRSoundW DrvJ2Sound.
From Skel Require Import SkCut.
From NativeWorld.Lib.Reusable Require YN0d.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvPost DrvLRRel LeafSite.
From NativeWorld.Exp Require DrvFSound DrvFRel.
From NativeWorld.Lib.Reusable Require YN0i.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG.
From NativeWorld.Exp Require PostK.
From NativeWorld.FnPc Require Import FgDefs.
(* FgSound (2026-11-13, fn-gen job): what an accepted function-body certificate means.
     fg_walk_sound   the walk of one head: SR from the head to its leaves (run_stopsU_sound, st_okF_branch,
                     frame_of_trans: kit lemmas, unchanged);
     fg_sound        THE GENERIC THEOREM: a contract S (FnForm2 summary form) holds at pc if
                       (1) the checker accepts the heads HD and returns the leaves LV (a computation),
                       (2) FgEntry: the contract's precondition puts the entry state in one of the heads,
                       (3) every leaf meets FgLeaf: a `ret` leaf gives the contract's return relation on the heap
                           view at return, a tail-call leaf continues by the callee's contract.
                     (2) and (3) are statements about the contract and the computed symbolic states only; the
                     code enters through (1).  The register conventions (ra, sp, callee-saved, FP state), the
                     allocator invariant at return, the stack area and errno writable, and the heap view outside
                     the callee's stack area are discharged here once. *)
Section s.
Lemma fg_auto_sound : forall d ts e s L E ms md (Q : config -> Prop),
  fg_auto e d ts s = Some L -> st_okF zsegs E s ms ->
  m_halted md = None -> m_vm_lazy md = [] ->
  (forall k s1 ms1, In (k, s1) L -> leaf_ok e k s1 = true -> st_okF zsegs E s1 ms1 ->
      skeleton (ss_mem s1) = skeleton (ss_mem s) -> frame_of E (ss_mem s) (ms_mem ms) (ms_mem ms1) ->
      SR zsegs (mkCfg ms1 md) Q) ->
  SR zsegs (mkCfg ms md) Q.
Proof.
induction d as [|d IH]; intros ts e s L E ms md Q Hw HS Hh Hl HK; cbn [NativeWorld.FnPc.FgDefs.fg_auto] in Hw;
destruct (run_stopsU false FG_FUEL _ s) as [s1 st] eqn:Hrun;
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false FG_FUEL _ E s s1 st ms HS Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr);
apply (SR_msteps zsegs ms ms1 md Q Hh Hl Hms);
(destruct st as [| | why]; [ | discriminate Hw | destruct why; try discriminate Hw]; cbv beta iota in HS1).
all: first
 [ destruct (auto_stop ts s1 && leaf_ok e (LTail (ss_pc s1)) s1) eqn:Hc; [|discriminate Hw]; injection Hw as <-;
   apply andb_prop in Hc as [_ Hc]; exact (HK _ s1 ms1 (or_introl eq_refl) Hc HS1 Hsk Hfr)
 | destruct (sv_eqb _ _ && leaf_ok e LRet s1) eqn:Hc; [|discriminate Hw]; injection Hw as <-;
   apply andb_prop in Hc as [_ Hc]; exact (HK LRet s1 ms1 (or_introl eq_refl) Hc HS1 Hsk Hfr)
 | discriminate Hw
 | idtac ].
destruct (fg_auto e d ts _) as [l1|] eqn:H1; [|discriminate Hw].
destruct (fg_auto e d ts (add_cond s1 (mkAC (neg_bc c) a b))) as [l2|] eqn:H2; [|discriminate Hw]. injection Hw as <-.
apply (st_okF_branch zsegs E s1 ms1 _ c a b HS1); intros _ HSc.
+ apply (IH ts e _ l1 E ms1 md Q H1 HSc Hh Hl). intros k s2 ms2 Hin Hok HS2 Hsk2 Hfr2.
  apply (HK k s2 ms2 (in_or_app _ _ _ (or_introl Hin)) Hok HS2); [rewrite Hsk2; exact Hsk|].
  exact (frame_of_trans E (ss_mem s) (ss_mem s1) _ _ _ (eq_sym Hsk) Hfr Hfr2).
+ apply (IH ts e _ l2 E ms1 md Q H2 HSc Hh Hl). intros k s2 ms2 Hin Hok HS2 Hsk2 Hfr2.
  apply (HK k s2 ms2 (in_or_app _ _ _ (or_intror Hin)) Hok HS2); [rewrite Hsk2; exact Hsk|].
  exact (frame_of_trans E (ss_mem s) (ss_mem s1) _ _ _ (eq_sym Hsk) Hfr Hfr2).
Qed.
Lemma fg_walk_sound : forall c e s L E ms md (Q : config -> Prop),
  fg_walk e c s = Some L -> st_okF zsegs E s ms ->
  m_halted md = None -> m_vm_lazy md = [] ->
  (forall k s1 ms1, In (k, s1) L -> leaf_ok e k s1 = true -> st_okF zsegs E s1 ms1 ->
      skeleton (ss_mem s1) = skeleton (ss_mem s) -> frame_of E (ss_mem s) (ms_mem ms) (ms_mem ms1) ->
      SR zsegs (mkCfg ms1 md) Q) ->
  SR zsegs (mkCfg ms md) Q.
Proof.
induction c as [| t IHt f IHf | tpc | d ts]; intros e s L E ms md Q Hw HS Hh Hl HK;
[ | | | exact (fg_auto_sound d ts e s L E ms md Q Hw HS Hh Hl HK)]; cbn [NativeWorld.FnPc.FgDefs.fg_walk] in Hw;
destruct (run_stopsU false FG_FUEL _ s) as [s1 st] eqn:Hrun;
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false FG_FUEL _ E s s1 st ms HS Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr);
apply (SR_msteps zsegs ms ms1 md Q Hh Hl Hms).
- destruct st as [| | why]; try discriminate Hw. destruct why; try discriminate Hw. cbv beta iota in HS1.
  destruct (sv_eqb _ _ && leaf_ok e LRet s1) eqn:Hc; [|discriminate Hw]. injection Hw as <-.
  apply andb_prop in Hc as [_ Hc]. exact (HK LRet s1 ms1 (or_introl eq_refl) Hc HS1 Hsk Hfr).
- destruct st as [| | why]; try discriminate Hw. destruct why; try discriminate Hw. cbv beta iota in HS1.
  destruct (fg_walk e t _) as [l1|] eqn:H1; [|discriminate Hw].
  destruct (fg_walk e f _) as [l2|] eqn:H2; [|discriminate Hw]. injection Hw as <-.
  apply (st_okF_branch zsegs E s1 ms1 _ c a b HS1); intros _ HSc.
  + apply (IHt e _ l1 E ms1 md Q H1 HSc Hh Hl). intros k s2 ms2 Hin Hok HS2 Hsk2 Hfr2.
    apply (HK k s2 ms2 (in_or_app _ _ _ (or_introl Hin)) Hok HS2); [rewrite Hsk2; exact Hsk|].
    exact (frame_of_trans E (ss_mem s) (ss_mem s1) _ _ _ (eq_sym Hsk) Hfr Hfr2).
  + apply (IHf e _ l2 E ms1 md Q H2 HSc Hh Hl). intros k s2 ms2 Hin Hok HS2 Hsk2 Hfr2.
    apply (HK k s2 ms2 (in_or_app _ _ _ (or_intror Hin)) Hok HS2); [rewrite Hsk2; exact Hsk|].
    exact (frame_of_trans E (ss_mem s) (ss_mem s1) _ _ _ (eq_sym Hsk) Hfr Hfr2).
- destruct st as [| |why]; try discriminate Hw. cbv beta iota in HS1.
  destruct (leaf_ok e (LTail tpc) s1) eqn:Hc; [|discriminate Hw]. injection Hw as <-.
  exact (HK (LTail tpc) s1 ms1 (or_introl eq_refl) Hc HS1 Hsk Hfr).
Qed.

Lemma fold_add_cond_mem : forall cs s, ss_mem (fold_left add_cond cs s) = ss_mem s.
Proof. induction cs as [|c cs IH]; intros s; [reflexivity|]. cbn [fold_left]. rewrite IH. reflexivity. Qed.
Lemma fold_add_cond_ok : forall E cs s ms, st_okF zsegs E s ms -> Forall (acond_ok E) cs ->
  st_okF zsegs E (fold_left add_cond cs s) ms.
Proof.
intros E cs. induction cs as [|[c a b] cs IH]; intros s ms HS Hc; [exact HS|].
inversion Hc as [|? ? Hc1 Hcs]; subst. cbn [fold_left]. apply IH; [|exact Hcs].
apply st_okF_add_cond; [exact HS | exact Hc1].
Qed.
End s.

Lemma fg_all_nth : forall pc hs LV, fg_all pc hs = Some LV ->
  forall i h, nth_error hs i = Some h -> exists L, nth_error LV i = Some L /\ fg_walk (fg_e pc) (fh_cert h) (fg_start pc h) = Some L.
Proof.
intros pc hs. induction hs as [|h0 hs IH]; intros LV Hall i h Hh; [destruct i; discriminate Hh|].
cbn [NativeWorld.FnPc.FgDefs.fg_all fold_right] in Hall. fold (fg_all pc hs) in Hall.
destruct (fg_walk (fg_e pc) (fh_cert h0) (fg_start pc h0)) as [l|] eqn:Hw; [|discriminate Hall].
destruct (fg_all pc hs) as [r|] eqn:Hr; [|discriminate Hall]. injection Hall as <-.
destruct i as [|i]; cbn [nth_error] in Hh |- *.
- injection Hh as <-. exists l. split; [reflexivity | exact Hw].
- exact (IH r eq_refl i h Hh).
Qed.

Section g. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Definition fg_E (s : fstate) (xs : nat -> word) : env := h_env (s_regs s) (@fp_regs (s_fx s)) xs.
(* the memory at return as the contract sees it: inside the callee's stack area as at entry, elsewhere the final memory *)
Definition hmem (stk : Z) (regs : bvmap 5 word) (m0 m1 : word -> option byte) : word -> option byte :=
  fun x => if (spZ regs - stk <=? bv_unsigned x) && (bv_unsigned x <? spZ regs) then m0 x else m1 x.

Variables (Args : Type) (Sct : scontract Args) (pc : Z) (HD : list fhead).
Variable xsf : nat -> fstate -> Args -> nat -> word.

(* (2) the entry: the precondition selects a head *)
Definition head_ok (s : fstate) (E : env) (h : fhead) : Prop :=
  mem_ok zsegs E (s_mem s) (fh_M h) /\ Forall (acond_ok E) (fh_conds h) /\
  (forall x, in_wrange E (fh_M h) x -> ~ owned B (s_L s) (s_A s) x).
Definition FgEntry : Prop := forall s a, NativeWorld.FnPc.FnForm.fc_pre (to_fc API Sct) s a ->
  exists i h, nth_error HD i = Some h /\ head_ok s (fg_E s (xsf i s a)) h.
(* (3) a leaf *)
Definition FgLeaf (i : nat) (h : fhead) (l : fleafk * sstate) : Prop :=
  forall s a, NativeWorld.FnPc.FnForm.fc_pre (to_fc API Sct) s a -> head_ok s (fg_E s (xsf i s a)) h ->
  forall ms1, st_okF zsegs (fg_E s (xsf i s a)) (snd l) ms1 -> frame_of (fg_E s (xsf i s a)) (fh_M h) (s_mem s) (ms_mem ms1) ->
  getr (ms_regs ms1) 1 = getr (s_regs s) 1 -> regs_preserved (s_regs s) (ms_regs ms1) ->
  match fst l with
  | LRet => sc_ret Sct (hs s) a (HS (s_L s) (s_A s) (hmem (sc_stk Sct) (s_regs s) (s_mem s) (ms_mem ms1)) (s_md s))
              (bv_unsigned (getr (ms_regs ms1) 10))
  | LTail _ => (forall r, reg_get (ms_fregs ms1) r = reg_get (@fp_regs (s_fx s)) r) ->
               SR zsegs (mkCfg ms1 (s_md s)) (fc_out (to_fc API Sct) s a)
  end.
Fixpoint all_leaves (i : nat) (hs0 : list fhead) (ls : list (list (fleafk * sstate))) : Prop :=
  match hs0, ls with
  | h :: hs', l :: ls' => Forall (FgLeaf i h) l /\ all_leaves (S i) hs' ls'
  | [], [] => True
  | _, _ => False
  end.
Lemma all_leaves_nth : forall hs0 ls i0, all_leaves i0 hs0 ls -> forall i h l, nth_error hs0 i = Some h -> nth_error ls i = Some l ->
  Forall (FgLeaf (i0 + i) h) l.
Proof.
induction hs0 as [|h0 hs0 IH]; intros ls i0 Ha i h l Hh Hl; [destruct i; discriminate Hh|].
destruct ls as [|l0 ls]; [destruct Ha|]. destruct Ha as [H0 Hr].
destruct i as [|i]; cbn [nth_error] in Hh, Hl.
- injection Hh as <-. injection Hl as <-. rewrite Nat.add_0_r. exact H0.
- replace (i0 + S i)%nat with (S i0 + i)%nat by lia. exact (IH ls (S i0) Hr i h l Hh Hl).
Qed.

Theorem fg_sound : forall LV, fg_all pc HD = Some LV -> FgEntry -> all_leaves 0 HD LV ->
  s_holds API Sct pc.
Proof.
intros LV Hall Hent Hlv [fx L A regs mem md] a Hpre.
destruct (Hent _ a Hpre) as (i & h & Hh & Hok). pose proof Hok as (HM & Hc & Hno).
destruct (fg_all_nth pc HD LV Hall i h Hh) as (Li & HLi & Hw).
pose proof (all_leaves_nth HD LV 0 Hlv i h Li Hh HLi) as HF. cbn [Nat.add] in HF.
pose proof Hpre as Hpre'. unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnForm2.abi_pre in Hpre'. cbn [s_fx s_L s_A s_regs s_mem s_md] in Hpre'.
destruct Hpre' as ((Hfrm & _ & Hcp) & _ & _).
pose proof Hcp as (HMR & _ & _ & Hret & _ & Hceil & Hsp63 & Hstk & _ & Herr & _).
set (E := fg_E (FS fx L A regs mem md) (xsf i (FS fx L A regs mem md) a)) in *.
set (ms := mkst regs (Z_to_bv 64 pc) mem (seg_rom zsegs)).
assert (HS0 : st_okF zsegs E (h_head pc (fh_M h)) ms) by exact (h_st_ok pc (fh_M h) _ regs mem Hfrm HM).
assert (HSe : st_okF zsegs E (fg_e pc) ms).
{ apply (h_st_ok pc [] _ regs mem Hfrm). split; [reflexivity | split; [constructor | exact I]]. }
pose proof (fold_add_cond_ok E (fh_conds h) _ ms HS0 Hc) as HSs. fold (fg_start pc h) in HSs.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh0 & Hlz & _).
unfold NativeWorld.FnPc.FnForm.f_entry, NativeWorld.FnPc.FnForm.f_at. cbn [s_fx s_L s_A s_regs s_mem s_md]. fold ms.
apply (fg_walk_sound (fh_cert h) (fg_e pc) (fg_start pc h) Li E ms md _ Hw HSs Hh0 Hlz).
intros k s1 ms1 Hin Hlok HS1 Hsk Hfr.
unfold fg_start in Hsk, Hfr. rewrite fold_add_cond_mem in Hsk, Hfr. cbn [ss_mem h_head] in Hsk, Hfr.
change (ms_mem ms) with mem in Hfr.
rewrite Forall_forall in HF. specialize (HF (k, s1) Hin). unfold FgLeaf in HF. cbn [fst snd] in HF.
unfold NativeWorld.FnPc.FgDefs.leaf_ok in Hlok. apply andb_prop in Hlok as [Hkeep Hk].
destruct (keepr_ok E (fg_e pc) s1 ms ms1 Hkeep HSe HS1) as (Hra1 & Hpres & Hfp & Hrv).
change (ms_regs ms) with regs in Hra1, Hpres. change (ms_fregs ms) with (@fp_regs fx) in Hfp.
specialize (HF (FS fx L A regs mem md) a Hpre Hok ms1 HS1 Hfr Hra1 Hpres).
destruct k as [|tpc].
2:{ exact (HF Hfp). }
(* the `ret` leaf *)
pose proof (ret_step E s1 ms1 HS1 Hrv Hk ltac:(rewrite Hra1; exact Hret)) as Hms2.
apply (SR_msteps zsegs ms1 _ md _ Hh0 Hlz Hms2). apply SR_ret.
pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & _).
set (m1 := ms_mem ms1) in *.
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
assert (WR : forall x, in_wrange E (fh_M h) x -> writable_at zsegs m1 x).
{ intros x Hx. apply (in_wrange_writable E m1 (ss_mem s1) x HM1). exact (in_wrange_skeleton E (fh_M h) (ss_mem s1) x (eq_sym Hsk) Hx). }
assert (EQ : forall x, 0 <= x < 2 ^ 64 -> ~ in_wrange E (fh_M h) x ->
  mbyte zsegs m1 x = mbyte zsegs mem x /\ (writable_at zsegs mem x <-> writable_at zsegs m1 x)).
{ intros x Hx Hn. apply mem_eq_at. apply Hfr. rewrite u64_id by exact Hx. exact Hn. }
assert (HMR1 : MR L A m1 md).
{ apply (MR_after API AX L A mem m1 md (in_wrange E (fh_M h)) HMR (YL01.in_wrange_dec E (fh_M h))).
  - exact Hfr.
  - exact Hno.
  - intros x Hx _. exact (WR x Hx). }
exists (FS (fp_of ms1) L A (ms_regs ms1) m1 md). left.
split; [unfold NativeWorld.FnPc.FnForm.f_at; cbn [s_fx s_L s_A s_regs s_mem s_md]; rewrite Hra1; reflexivity|].
unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret, hs. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk].
split.
{ unfold NativeWorld.FnPc.FnForm.ret_std. cbn [s_fx s_L s_A s_regs s_mem s_md]. split; [split; [exact Hfrm1 | exact Hfp]|]. split; [exact Hpres | exact HMR1]. }
split.
{ intros x Hx. destruct (YL01.in_wrange_dec E (fh_M h) x) as [Y|Y]; [exact (WR x Y)|].
  assert (Hx64 : 0 <= x < 2 ^ 64) by (destruct Hx as [Hx|Hx]; lia).
  apply (proj1 (proj2 (EQ x Hx64 Y))). destruct Hx as [Hx|Hx]; [exact (Hstk x Hx) | exact (Herr x Hx)]. }
exists (HS L A (hmem (sc_stk Sct) regs mem m1) md). split.
{ unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_mem h_md s_L s_A s_mem s_md s_regs].
  split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
  intros x Hx Hns.
  assert (Hm : hmem (sc_stk Sct) regs mem m1 (Z_to_bv 64 x) = m1 (Z_to_bv 64 x)).
  { unfold hmem. rewrite u64_id by exact Hx.
    destruct ((spZ regs - sc_stk Sct <=? x) && (x <? spZ regs)) eqn:Hb; [|reflexivity].
    exfalso. apply Hns. left. apply andb_prop in Hb as [B1 B2]. apply Z.leb_le in B1. apply Z.ltb_lt in B2. lia. }
  destruct (mem_eq_at m1 _ x Hm) as [P1 P2]. split; [exact P1 | tauto]. }
exact HF.
Qed.
End g.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
