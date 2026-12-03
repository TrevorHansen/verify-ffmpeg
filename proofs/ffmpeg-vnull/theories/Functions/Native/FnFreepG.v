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
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation C_av_freep := (@NativeWorld.FnPc.FnAvFreep2.C_av_freep native_image_ctx) (only parsing).
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation S_av_freep := (@NativeWorld.FnPc.FnForm2.S_av_freep native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation av_freep_ok2 := (@NativeWorld.FnPc.FnAvFreep2.av_freep_ok2 native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation freep2_pre := (@NativeWorld.FnPc.FnAvFreep2.freep2_pre native_image_ctx) (only parsing).
Local Notation freep2_ret := (@NativeWorld.FnPc.FnAvFreep2.freep2_ret native_image_ctx) (only parsing).
Local Notation gsite := (@NativeWorld.FnPc.FnSiteG.gsite native_image_ctx) (only parsing).
Local Notation gsite_check := (@NativeWorld.FnPc.FnSiteG.gsite_check native_image_ctx) (only parsing).
Local Notation h8 := (@NativeWorld.FnPc.FnForm2.h8 native_image_ctx) (only parsing).
Local Notation hrange := (@NativeWorld.FnPc.FnForm2.hrange native_image_ctx) (only parsing).
Local Notation hsame := (@NativeWorld.FnPc.FnForm2.hsame native_image_ctx) (only parsing).
Local Notation hzero := (@NativeWorld.FnPc.FnForm2.hzero native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation ns_ok := (@NativeWorld.FnPc.FnSiteG.ns_ok native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation vis_eq := (@NativeWorld.FnPc.FnSiteG.vis_eq native_image_ctx) (only parsing).
Local Notation wr8_sound := (@NativeWorld.FnPc.FnBase.wr8_sound native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation wr_not_owned := (@NativeWorld.FnPc.FnSite.wr_not_owned native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG.
(* FnFreepG (2026-11-13, site-rules job): the NULL-pointer av_freep call rule RE-DERIVED from the generic rule.
   S_av_freepN       the NULL case of FnForm2.S_av_freep as a summary of its own, with one clause ADDED: the eight
                     bytes of the slot are still writable at return.  S_av_freep does not say so (sum_freep gives
                     only their contents), and without it no caller can keep the slot in a write range;
   av_freepN_ok      s_holds S_av_freepN at av_freep's address, from the proved contract FnAvFreep2.av_freep_ok2;
   fpn_site(_ok)     its site adapter: the contract-specific part of FnSite.freepN_check (a0 = base + offset inside
                     a write range, the eight bytes zero) plus slot_ok: the slot lies outside the callee's stack
                     area (a frame slot of the caller at or above sp, or inside a ghost block);
   freepN_site_g     the instance of FnSiteG.gsite: FnSite.freepN_site's statement with gsite_check / gsite_state. *)

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Definition S_av_freepN : scontract (Z * word) :=
  SC ALLOC_STACK (fun a => [fst a]) (fun _ a x => rng (fst a) 8 x)
     (fun h a => hrange h (fst a) 8 /\ h8 h (fst a) (bv_unsigned (snd a)) /\ bv_unsigned (snd a) = 0)
     (fun h a h' _ => (hzero h' (fst a) 8 /\ hsame (rng (fst a) 8) h h') /\
                      (forall i, 0 <= i < 8 -> writable_at zsegs (h_mem h') (fst a + i)))
     s_noexit.
(* it is S_av_freep's NULL case, plus the writability clause *)
Lemma S_av_freepN_case : forall h p q h' r,
  (sc_pre S_av_freep h (p, q, None) <-> sc_pre S_av_freepN h (p, q)) /\
  (sc_ret S_av_freepN h (p, q) h' r -> sc_ret S_av_freep h (p, q, None) h' r).
Proof. intros h p q h' r. split; [reflexivity|]. intros [H _]. exact H. Qed.

Theorem av_freepN_ok : s_holds API S_av_freepN AV_FREEP.
Proof.
intros [fx L A regs mem md] [p q] Hpre0. unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, S_av_freepN, NativeWorld.FnPc.FnForm2.abi_pre, hs in Hpre0.
cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk sc_a sc_fp sc_pre fst snd h_L h_A h_mem h_md] in Hpre0.
destruct Hpre0 as ((Hfrm & Harg & Hcp) & _ & (Hur & Hq & Hq0)).
pose proof (Harg 0%nat p eq_refl ltac:(lia)) as Ha0.
replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) in Ha0 by (apply bv_eq; reflexivity).
pose proof Hcp as (HMR & _ & _ & Hret & _ & Hceil & Hsp63 & Hstk & _ & Herr & _).
set (s := FS fx L A regs mem md).
assert (Hpre : NativeWorld.FnPc.FnForm.fc_pre (C_av_freep API) s (p, q, None)).
{ unfold NativeWorld.FnPc.FnAvFreep2.C_av_freep, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnAvFreep2.freep2_pre, s. cbn [s_fx s_L s_A s_regs s_mem s_md].
  split; [exact Hfrm|]. split; [exact Ha0|]. split; [exact Hur|]. split; [exact Hq|]. split; [exact HMR|].
  split; [exact Hret | exact Hq0]. }
eapply SR_mono; [exact (av_freep_ok2 API AX s (p, q, None) Hpre)|].
intros c' (s' & [(Ec & R) | (xpc & _ & [])]). exists s'. left. split; [exact Ec|].
destruct s' as [fx' L' A' regs' mem' md'].
unfold NativeWorld.FnPc.FnAvFreep2.C_av_freep, fc_ret, NativeWorld.FnPc.FnAvFreep2.freep2_ret, s in R. cbn [s_fx s_L s_A s_regs s_mem s_md] in R.
destruct R as (Hstd & (EL & EA & Emd) & Hfe & Hbz & Hwz). cbn [s_fx s_L s_A s_regs s_mem s_md] in EL, EA, Emd. subst L' A' md'.
assert (EQ : forall a, 0 <= a < 2 ^ 64 -> ~ (p <= a < p + 8) ->
  mbyte zsegs mem' a = mbyte zsegs mem a /\ (writable_at zsegs mem a <-> writable_at zsegs mem' a)).
{ intros a Ha Hn. apply mem_eq_at. apply Hfe. unfold FP8. rewrite u64_id by exact Ha. exact Hn. }
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret, S_av_freepN, hs. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk sc_a sc_fp sc_ret fst snd].
split; [exact Hstd|].
split.
{ intros x Hx. destruct (NativeWorld.Exp.DrvFRel.rng_dec p (p + 8) x) as [Y|Y]; [replace x with (p + (x - p)) by lia; apply Hwz; lia|].
  assert (Hxr : 0 <= x < 2 ^ 64).
  { unfold s, scratch_k, spZ, ALLOC_STACK in *. cbn [s_regs] in *. destruct Hx as [Hx|Hx]; lia. }
  apply (proj1 (proj2 (EQ x Hxr Y))). unfold s in Hx. cbn [s_regs] in Hx. destruct Hx as [Hx|Hx]; [exact (Hstk x Hx) | exact (Herr x Hx)]. }
exists (HS L A mem' md). split.
{ unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_mem h_md s_L s_A s_mem s_md]. split; [reflexivity|]. split; [reflexivity|].
  split; [reflexivity|]. intros y0 _ _. split; [reflexivity | tauto]. }
split; [|exact Hwz].
split; [exact Hbz|].
unfold NativeWorld.FnPc.FnForm2.hsame, rng. cbn [h_L h_A h_mem h_md]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
intros y0 Hy0 Hn. exact (EQ y0 Hy0 Hn).
Qed.

(* ---------- the site adapter ---------- *)
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.
(* the slot base n + o .. + 8 is outside the callee's stack area and errno: a slot of the caller's frame (anchored
   above the allocator's ceiling, at or above sp or wholly below the callee's area), or inside a ghost block *)
Definition slot_ok (G : facts) (gb : list (nat * Z)) (ss : sstate) (n : nat) (o : Z) : bool :=
  match n with
  | O => match sp_of (sr_get (ss_regs ss) 2), anch_lo G 0 with
         | Some sp, Some K => ((sp <=? o) || (o + 8 <=? sp - ALLOC_STACK)) && (0 <=? K + o)
         | _, _ => false
         end
  | _ => match blk_size gb n with Some sz => (0 <=? o) && (o + 8 <=? sz) | None => false end
  end.
Definition fpn_site : nsite :=
  NS (fun ss gs k =>
        wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) &&
        match sr_get (ss_regs ss) 10 with
        | SOff n o => zero_check zsegs (ss_mem ss) (SOff n o) 8 && wr8 (ss_mem ss) (Some n) o &&
                      slot_ok (ss_facts ss) (gbL (ss_facts ss) gs) ss n o
        | _ => false
        end)
     (fun ss => ss_mem ss) (fun _ => None).
Lemma fpn_site_ok : forall PC, ns_ok API E0 mem0 md0 L0 A0 gb0 STK (Z * word) S_av_freepN PC fpn_site.
Proof.
intros PC E ss ms md L A gs k sp HI _ Hcpre Hsp2 Hsp Hns.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
unfold fpn_site, ns_chk, ns_mem, ns_res in *. apply andb_prop in Hns as [Hwr0 Ha0].
destruct (sr_get (ss_regs ss) 10) as [| n o | | | | | | | | |] eqn:Hr10; try discriminate Ha0.
apply andb_prop in Ha0 as [Ha0 Hslot]. apply andb_prop in Ha0 as [Hzero Hw8].
pose proof (wr_checkb_mono _ _ (gbL_le E _ gs HG) _ _ _ Hwr0) as Hwr.
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
set (p := base_val E (Some n) + o).
destruct (wr8_sound E mem (ss_mem ss) (Some n) o HM Hw8) as (Hp0 & Hp8 & Hw).
fold p in Hp0, Hp8, Hw.
assert (G10 : getr regs 10%bv = Z_to_bv 64 p).
{ unfold regs. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite Hr10. reflexivity. }
pose proof (zero_check_sound zsegs E mem (ss_mem ss) (SOff n o) 8 HM Hzero) as Hz.
assert (Hdp : bv_unsigned (sv_denot E (SOff n o)) = p).
{ cbn [sv_denot]. unfold p. cbn [base_val]. apply u64_id. unfold p in Hp0, Hp8. cbn [base_val] in Hp0, Hp8. lia. }
rewrite Hdp in Hz.
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
pose proof Hcpre as (_ & _ & _ & _ & _ & Hceil & Hsp63 & _).
cbn [sc_stk S_av_freepN] in Hceil.
exists (p, Z_to_bv 64 0), mem.
cbn [sc_stk sc_a sc_fp sc_pre sc_ret sc_exit S_av_freepN fst snd].
split.
{ intros i w Hn Hi. destruct i as [|i]; [|destruct i; discriminate Hn]. injection Hn as <-.
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) by (apply bv_eq; reflexivity). exact G10. }
split.
{ intros x Hx Hs. unfold rng in Hx. unfold scratch_k in Hs. fold regs in Hsp. rewrite Hsp in Hs.
  unfold slot_ok in Hslot. destruct n as [|n'].
  - rewrite Hsp2 in Hslot. cbn [sp_of] in Hslot.
    destruct (anch_lo (ss_facts ss) 0) as [K|] eqn:HK; [|discriminate Hslot].
    apply andb_prop in Hslot as [Hs1 Hs2]. apply Z.leb_le in Hs2.
    pose proof (stack_anchored_sound E _ 0%nat K HSA HK) as Han.
    unfold p in Hx. cbn [base_val] in Hx. unfold ALLOC_STACK in *.
    apply orb_prop in Hs1 as [Hs1|Hs1]; apply Z.leb_le in Hs1; destruct Hs as [Hs|Hs]; lia.
  - pose proof (blk_size_le _ _ (S n') (gbL_le E _ gs HG)) as Hle.
    destruct (blk_size (gbL (ss_facts ss) gs) (S n')) as [sz|] eqn:Hb1; [|discriminate Hslot].
    destruct (blk_size (gbx E gs) (S n')) as [sz'|] eqn:Hb2; [|contradiction Hle]. cbn [osz_le] in Hle.
    apply andb_prop in Hslot as [Hs1 Hs2]. apply Z.leb_le in Hs1. apply Z.leb_le in Hs2.
    destruct HH as (HH1 & _). destruct (HH1 (S n') sz' (blk_size_In _ _ _ Hb2)) as (_ & _ & p0 & Hp0' & Hpa).
    unfold p in Hx. cbn [base_val] in Hx. rewrite <- Hpa in Hx.
    destruct (mr_blocks B MR LAWS L A mem md p0 sz' (x - ptr_addr L p0) HMR Hp0' ltac:(lia)) as (_ & Hlo & Hhi & _).
    pose proof (ax_blocks_img AX L A mem md p0 sz' (x - ptr_addr L p0) HMR Hp0' ltac:(lia)) as Hni.
    replace (ptr_addr L p0 + (x - ptr_addr L p0)) with x in Hni by lia.
    rewrite Hsp in Hceil.
    destruct Hs as [Hs|Hs]; [unfold ALLOC_STACK in *; lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs)))]. }
split.
{ split.
  { split; [exact Hp0|]. split; [exact Hp8|]. intros i Hi. cbn [h_mem h_L h_A]. split; [exact (proj1 (Hw i Hi))|].
    exact (wr_not_owned API AX E _ _ k L A mem md _ HH HMR HG HSA Hwr _ (proj2 (Hw i Hi))). }
  split; [|reflexivity].
  intros j Hj. cbn [h_mem]. rewrite (Hz (Z.of_nat j)) by lia. do 8 (destruct j as [|j]; [reflexivity|]). lia. }
split; [exact HM|]. split; [exact (wdom_skel _ _ eq_refl)|].
split; [intros x _ _; split; [reflexivity | tauto]|].
split; [intros x _ Hx; exact Hx|].
split; [|intros h' xpc []].
intros h' r ((Hzh & (EL & EA & Emd & Hsame)) & Hwh). cbn [h_L h_A h_mem h_md] in EL, EA, Emd, Hsame, Hzh.
split; [exact EL|]. split; [exact EA|]. split; [exact Emd|]. split; [|exact I].
intros x Hx _. destruct (NativeWorld.Exp.DrvFRel.rng_dec p (p + 8) x) as [Y|Y].
- unfold NativeWorld.FnPc.FnSiteG.vis_eq. split.
  + replace x with (p + (x - p)) by lia. rewrite (Hzh (x - p) ltac:(lia)), (Hz (x - p) ltac:(lia)). reflexivity.
  + split; intros _.
    * replace x with (p + (x - p)) by lia. apply Hwh. lia.
    * replace x with (p + (x - p)) by lia. exact (proj1 (Hw (x - p) ltac:(lia))).
- exact (Hsame x Hx Y).
Qed.

(* ---------- the NULL-pointer av_freep rule as an instance of the generic rule ---------- *)
Theorem freepN_site_g : forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsite_check (Z * word) S_av_freepN AV_FREEP fpn_site ss gs ra sp k = true ->
  (forall E' ms', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsite_state (Z * word) S_av_freepN fpn_site ss ra sp k) ms' md L A (gbx E' gs) (k + KSTEP) ->
     realizes zsegs (mkCfg ms' md) T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
exact (gsite API AX E0 mem0 md0 L0 A0 gb0 STK (Z * word) S_av_freepN AV_FREEP av_freepN_ok ltac:(vm_compute; discriminate)
         fpn_site (fpn_site_ok AV_FREEP)).
Qed.
End c.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
