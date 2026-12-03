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
Require NativeWorld.Exp.ReaSite.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.Exp.VnWire.
Require NativeWorld.FnPc.CLang.
Require NativeWorld.FnPc.FgDefs.
Require NativeWorld.FnPc.FgFree.
Require NativeWorld.FnPc.FgLib.
Require NativeWorld.FnPc.FgSound.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnFreepF.
Require NativeWorld.FnPc.FnOwn.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.FnPc.NamedProps.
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
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation FgEntry := (@NativeWorld.FnPc.FgSound.FgEntry native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation S_av_freepL := (@NativeWorld.FnPc.FnFreepF.S_av_freepL native_image_ctx) (only parsing).
Local Notation all_leaves := (@NativeWorld.FnPc.FgSound.all_leaves native_image_ctx) (only parsing).
Local Notation av_freep_live_ok := (@NativeWorld.FnPc.NamedProps.av_freep_live_ok native_image_ctx) (only parsing).
Local Notation chunk_atom := (@NativeWorld.FnPc.FgLib.chunk_atom native_image_ctx) (only parsing).
Local Notation fg_all := (@NativeWorld.FnPc.FgDefs.fg_all native_image_ctx) (only parsing).
Local Notation fg_free_tail := (@NativeWorld.FnPc.FgFree.fg_free_tail native_image_ctx) (only parsing).
Local Notation fg_leaves := (@NativeWorld.FnPc.FgDefs.fg_leaves native_image_ctx) (only parsing).
Local Notation fg_sound := (@NativeWorld.FnPc.FgSound.fg_sound native_image_ctx) (only parsing).
Local Notation head_ok := (@NativeWorld.FnPc.FgSound.head_ok native_image_ctx) (only parsing).
Local Notation hframe_mono := (@NativeWorld.FnPc.FgFree.hframe_mono native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation rd8_h8 := (@NativeWorld.FnPc.CLang.rd8_h8 native_image_ctx) (only parsing).
Local Notation region_okG := (@NativeWorld.FnPc.FgLib.region_okG native_image_ctx) (only parsing).
Local Notation sum_freep := (@NativeWorld.FnPc.FnForm2.sum_freep native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
Local Notation zeros_at_sound := (@NativeWorld.FnPc.FgLib.zeros_at_sound native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FgDefs FgSound FgLib FgFree CLang FnOwn.
From NativeWorld.FnPc Require Import FnFreepF NamedProps.
From FnPc Require CLBin.
From NativeWorld.Lib Require Import ZAllocator.
From NativeWorld.Exp Require Import VnWire.
(* FV_fpl (fn-gen validation): av_freep, live block (FnFreepF.S_av_freepL, named NamedProps.av_freep_live_ok),
   through fg_sound with one head (the 8-byte slot at a0, writable, its value the atom 200) and the tail call into
   libc free discharged by FgFree.fg_free_tail. *)
Definition PC := CLBin.PC_av_freep.
Definition HD : list fhead := [FH [] [YP09.mkRegion (Some 10%nat) 0 8 0 8 [mkChunk 0 (CVal 8 (SOff 200 0))]] (FAuto 12 [FREE_PC])].
Definition LV := Eval vm_compute in fg_leaves PC HD.
Lemma all_ok : fg_all PC HD = Some LV. Proof. vm_compute. reflexivity. Qed.
Definition xsf (i : nat) (s : fstate) (a : freepL_args) (k : nat) : word := snd (fst (fst a)).
Section p. Context {rc : RunCeil}.
Lemma entry : FgEntry ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) _ S_av_freepL HD xsf.
Proof.
intros [fx L A regs mem md] [[[p q] pq] n] Hpre. destruct Hpre as ((Hfrm & Harg & Hcp) & _ & Hp).
cbn [NativeWorld.FnPc.FnFreepF.S_av_freepL sc_a sc_pre s_regs s_fx hs h_mem s_mem s_L s_A s_md fst snd] in Harg, Hp. destruct Hp as (Hur & Hq & (Hin & Hqa) & Hsep & Hstb).
exists 0%nat. eexists. split; [unfold HD; reflexivity|]. unfold NativeWorld.FnPc.FgSound.head_ok. cbn [fh_M fh_conds].
set (E := fg_E (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) (p, q, pq, n))) in *.
assert (B10 : bv_unsigned (ew E 10) = p) by (pose proof (proj1 Hur); pose proof (proj1 (proj2 Hur)); exact (env_arg (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) (p, q, pq, n)) _ 0 _ Harg eq_refl ltac:(lia) ltac:(lia))).
split; [split; [reflexivity | split]|].
- forall_split. apply (region_okG E (HS L A mem md) (Some 10%nat) 0 8 0 8 _ p); [cbn [base_val]; lia | exact Hur | lia | lia | forall_split].
  apply (chunk_atom E (HS L A mem md) _ 0 8 (bv_unsigned q) 0 (bv_unsigned q) p ltac:(lia)); [| cbn [base_val]; lia | | ].
  + apply rd8_h8. split; [apply (bv_unsigned_in_range 64) | exact Hq].
  + unfold E, xsf. rewrite fgE_x. cbn [snd]. symmetry. apply Z_to_bv_bv_unsigned.
  + apply Z.mod_small. apply (bv_unsigned_in_range 64).
- disj_tac.
- split; [forall_split|]. notowned_tac.
Qed.
Lemma leaves : all_leaves ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) _ S_av_freepL xsf 0 HD LV.
Proof.
cbn [NativeWorld.FnPc.FgSound.all_leaves HD LV]. repeat split. forall_split.
intros [fx L A regs mem md] [[[p q] pq] n] Hpre Hok ms1 HS1 Hfr Hra Hpres Hfp; cbn [fst snd] in *.
pose proof Hpre as Hpre0. destruct Hpre as ((Hfrm & Harg & Hcp) & Hfpo & Hp).
cbn [NativeWorld.FnPc.FnFreepF.S_av_freepL sc_a sc_pre sc_fp sc_stk s_regs s_fx hs h_mem s_mem s_L s_A s_md fst snd] in Harg, Hp, Hfpo. destruct Hp as (Hur & Hq & (Hin & Hqa) & Hsep & Hstb).
cbn [hs h_A h_L s_L s_A] in Hin, Hqa, Hstb. unfold slot_stable in Hstb. cbn [hs h_A h_L s_L s_A] in Hstb.
set (E := fg_E (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) (p, q, pq, n))) in *.
assert (B10 : bv_unsigned (ew E 10) = p) by (pose proof (proj1 Hur); pose proof (proj1 (proj2 Hur)); exact (env_arg (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) (p, q, pq, n)) _ 0 _ Harg eq_refl ltac:(lia) ltac:(lia))).
assert (X0 : bv_unsigned (ew E 200) = bv_unsigned q) by exact (f_equal bv_unsigned (fgE_x (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) (p, q, pq, n)) 0)).
pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & _).
pose proof ALLOC_STACK as _.
apply (fg_free_tail ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) rc) _ S_av_freepL (FS fx L A regs mem md) (p, q, pq, n) E [YP09.mkRegion (Some 10%nat) 0 8 0 8 [mkChunk 0 (CVal 8 (SOff 200 0))]] ms1 ltac:(cbn; lia) Hpre0).
- exact (proj2 (proj2 Hok)).
- intros x Hx. apply (in_wrange_writable E _ _ x HM1). eapply (in_wrange_skeleton E _ _ x); [ | exact Hx]; vm_compute; reflexivity.
- exact Hfr.
- exact (st_okF_mkst zsegs E _ ms1 HS1 eq_refl).
- exact Hfrm1.
- exact Hra.
- exact Hpres.
- exact Hfp.
- right. exists pq, n. split; [exact Hin|]. split.
  { regz HS1 (10%bv : reg). rewrite X0. unfold zcanon, M64. rewrite Z.add_0_r. rewrite Z.mod_small by apply (bv_unsigned_in_range 64). symmetry. exact Hqa. }
  intros h' r HF HH HV HK. cbn [NativeWorld.FnPc.FnFreepF.S_av_freepL sc_ret sc_stk fst snd]. cbn [s_L s_A s_regs s_mem s_md s_fx] in *. pose proof (proj1 Hur) as P0. pose proof (proj1 (proj2 Hur)) as P8.
  pose proof (zeros_at_sound E _ _ (Some 10%nat) 0 8 HM1 eq_refl) as Z8. cbn [base_val] in Z8. rewrite B10 in Z8.
  assert (NS : forall i, 0 <= i < 8 -> ~ scratch_k B ALLOC_STACK regs (p + i)).
  { intros i Hi Hs. apply (Hfpo (p + i)); [unfold rng; lia | exact Hs]. }
  assert (SL : forall i, 0 <= i < 8 -> mbyte zsegs (h_mem h') (p + i) = mbyte zsegs (ms_mem ms1) (p + i) /\ writable_at zsegs (h_mem h') (p + i)).
  { intros i Hi. apply HK; [lia | exists (YP09.mkRegion (Some 10%nat) 0 8 0 8 [mkChunk 0 (CVal 8 (SOff 200 0))]); split; [left; reflexivity | cbn [r_base r_wlo r_whi base_val]; lia] | unfold rng; lia | exact (NS i Hi) |].
    destruct Hstb as [Hc | (pb & nb & Hne & Hpb & Hlo & Hhi)].
    - left. split; [lia|]. exact (proj2 (proj2 (proj2 Hur) i Hi)).
    - right. exists pb, nb. split; [exact Hpb|]. split; [exact Hne | lia]. }
  split; [|intros i Hi; exact (proj2 (SL i Hi))].
  unfold NativeWorld.FnPc.FnForm2.sum_freep. split; [|split].
  + intros i Hi. rewrite (proj1 (SL i Hi)). rewrite <- (Z8 i ltac:(lia)). f_equal. lia.
  + apply (hframe_mono (in_wrange E [YP09.mkRegion (Some 10%nat) 0 8 0 8 [mkChunk 0 (CVal 8 (SOff 200 0))]]) _ _ _ _); [|exact HF]. intros x (r0 & Hin0 & Hr0). cbn [In] in Hin0.
    destruct Hin0 as [<-|[]]. cbn [r_base r_wlo r_whi base_val] in Hr0. unfold rng. lia.
  + exact HH.
Qed.
End p.
Theorem av_freep_live_ok_fg : NativeWorld.FnPc.NamedProps.av_freep_live_ok.
Proof. intros rc. exact (fg_sound ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) rc) _ S_av_freepL PC HD xsf LV all_ok entry leaves). Qed.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
