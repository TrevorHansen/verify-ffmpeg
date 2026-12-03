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
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HI1 := (@NativeWorld.Lib.Reusable.YN06.HI1 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation Inv2_factsU := (@NativeWorld.Exp.DrvWSound.Inv2_factsU native_image_ctx) (only parsing).
Local Notation InvL := (@NativeWorld.Exp.DrvLRSound.InvL native_image_ctx) (only parsing).
Local Notation InvL_coal := (@NativeWorld.Exp.DrvLRSound.InvL_coal native_image_ctx) (only parsing).
Local Notation block_sep_check_mono := (@NativeWorld.Exp.Drv6S1.block_sep_check_mono native_image_ctx) (only parsing).
Local Notation cfg_ins_okP := (@NativeWorld.Exp.DrvJ2Defs.cfg_ins_okP native_image_ctx) (only parsing).
Local Notation cfg_insert_ok := (@NativeWorld.Exp.CfgSnd.cfg_insert_ok native_image_ctx) (only parsing).
Local Notation node_runL := (@NativeWorld.Exp.DrvLRSound.node_runL native_image_ctx) (only parsing).
Local Notation pay_blk := (@NativeWorld.Exp.DrvPPay.pay_blk native_image_ctx) (only parsing).
Local Notation runJ := (@NativeWorld.Exp.DrvJ2Defs.runJ native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvJ2Cfg.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* DrvJ2Cfg: the config-view steps of DrvJ2Defs.runJ keep DrvLRSound.InvL, and node_runJ (node_runL for runJ).
   - IL_drop: dropping the view (CfgDefs.cfg_drop) keeps InvL (CfgSnd.cfg_drop_ok; write ranges only shrink);
   - IL_ins: inserting the view keeps InvL when cfg_ins_okP passes and the entry env's data streams satisfy cfg_ed
     (stream 1 = the last 1024 bytes of stream 0).  CfgSnd.cfg_insert_ok, with the payload block from PayloadInv
     (bytes ed E 0, unchanged since the entry), end = in + n from the facts' condition end_condP (no wrap: the block
     lies below alloc_ceiling), n >= 1024 from cfg_ed, ed E = ed E0 from RelL's env_agree, and the other ghost blocks
     at other addresses (PayloadInv's last clause); the view has no write range, so RelL is kept.
   - node_runJ: a runJ segment from InvL ends in InvL. *)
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
From NativeWorld.Exp Require Import DrvWDefs DrvWLin DrvWSite DrvWSound DrvPDefs DrvPSound DrvLRRel DrvLRDefs.
From NativeWorld.Exp Require DrvFSound DrvFSite2.
From NativeWorld.Exp Require Import DrvLRSound.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.

Lemma savok_agreeK : forall E0 E E' k, savok E0 E -> env_agree k E E' -> (KLR <= k)%nat -> savok E0 E'.
Proof. intros E0 E E' k H [HA _] Hk n Hn. rewrite (HA n ltac:(pose proof (is_sav_lt n Hn); lia)). exact (H n Hn). Qed.

From ProofKit.Reusable Require Import YO0c YO0a.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.

Lemma in_wrange_filter : forall E (f : YP09.region -> bool) rs a, in_wrange E (List.filter f rs) a -> in_wrange E rs a.
Proof. intros E f rs a (r & Hr & Ha). apply filter_In in Hr. exists r. split; [exact (proj1 Hr) | exact Ha]. Qed.
Lemma in_wrange_rcfg : forall E rs a, in_wrange E (rcfg :: rs) a -> in_wrange E rs a.
Proof.
intros E rs a (r & [<-|Hr] & Ha); [| exists r; split; assumption].
exfalso. unfold rcfg in Ha. cbn [r_base r_wlo r_whi] in Ha. lia.
Qed.
Lemma conds_ok_In : forall E l c, conds_ok E l -> In c l -> acond_ok E c.
Proof.
intros E l c. induction l as [|x l IH]; cbn; [tauto|]. intros [H1 H2] [<-|Hin]; [exact H1 | exact (IH H2 Hin)].
Qed.
Lemma end_cond_sem : forall E G, facts_ok E G -> existsb is_end_cond (f_conds G) = true ->
  bv_unsigned (ew E A_END) = (bv_unsigned (ew E A_PIN) + bv_unsigned (ew E A_PN)) mod 2 ^ 64.
Proof.
intros E G (_ & HC & _) Hx. apply existsb_exists in Hx as (c & Hin & Hc).
pose proof (conds_ok_In E _ c HC Hin) as Hok. unfold acond_ok in Hok. unfold is_end_cond in Hc.
destruct c as [cc ca cb]; cbn [ac_c ac_a ac_b] in *. destruct cc; try discriminate.
apply andb_prop in Hc as [Ha Hb]. apply sv_eqb_eq in Ha. apply sv_eqb_eq in Hb. subst ca cb.
rewrite branch_eq in Hok. apply Z.eqb_eq in Hok. rewrite denot_off0 in Hok. rewrite <- Hok.
unfold end_keyP. cbn [sv_denot]. rewrite zalu64_sound. unfold zalu64. cbn [zalu_raw]. try rewrite Z_to_bv64_canon.
rewrite !Z.add_0_r. unfold zcanon, M64.
pose proof (bv_unsigned_in_range 64 (ew E A_PIN)) as R1. pose proof (bv_unsigned_in_range 64 (ew E A_PN)) as R2.
change (bv_modulus 64) with (2 ^ 64) in R1, R2.
rewrite !(Z.mod_small (bv_unsigned _)) by lia. rewrite Z_to_bv_unsigned. apply bv_wrap64_mod.
Qed.

Section m. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Variable lin : bool.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.
Variable T : TSet.
Hypothesis CFG0 : cfg_ed (ed E0).
Local Notation IL := (InvL API E0 mem0 md0 L0 A0 gb0 STK).

Lemma IL_drop : forall E s ms md L A gb k, IL E s ms md L A gb k -> IL E (cfg_drop s) ms md L A gb k.
Proof.
intros E s ms md L A gb k ((((HS & HSA & HMR & HW & HB & HH) & Hid) & HP) & HRel & R).
split; [split; [split; [|exact Hid] | exact HP]|].
- split; [exact (cfg_drop_ok zsegs E s ms HS)|]. exact (conj HSA (conj HMR (conj HW (conj HB HH)))).
- split; [|exact R]. destruct HRel as (H1 & H2 & H3 & H4 & H5 & H6 & H7 & H8 & H9 & H10 & H11 & HWR).
  do 11 (split; [assumption|]). intros a Ha. apply HWR. exact (in_wrange_filter E _ (ss_mem s) a Ha).
Qed.

Lemma IL_fin : forall E s st ms md L A gb k, IL E s ms md L A gb k -> IL E (fin_drop s st) ms md L A gb k.
Proof. intros E s st ms md L A gb k H. destruct st; cbn [fin_drop]; [exact (IL_drop E s ms md L A gb k H) | exact H | exact H]. Qed.

Lemma IL_ins : forall E s ms md L A gs k, IL E s ms md L A (gbx E gs) k ->
  cfg_ins_okP s (gbL (ss_facts s) gs) = true -> IL E (cfg_ins s) ms md L A (gbx E gs) k.
Proof.
intros E s ms md L A gs k HI Hok.
pose proof HI as ((((HS & HSA & HMR & HW & HB & HH) & Hid) & HP) & HRel & R).
pose proof HS as (_ & _ & _ & _ & _ & _ & _ & _ & HG).
unfold NativeWorld.Exp.DrvJ2Defs.cfg_ins_okP in Hok. apply andb_prop in Hok as [Hok Hcond]. apply andb_prop in Hok as [_ Hsep].
pose proof (block_sep_check_mono _ _ (gbL_le E _ gs HG) _ _ Hsep) as Hsep'.
pose proof HP as (Hn0 & Hlen & (q & Hq & Hqa) & Hby & Hgb).
destruct (pay_blk API E L A (ms_mem ms) md (gbx E gs) HP HMR) as (_ & _ & _ & Hlo & Hhi).
pose proof YM05.alloc_ceiling_val as ACV.
assert (Hed : ed E = ed E0) by (destruct HRel as (_ & _ & _ & _ & HEA & _); exact (proj2 HEA)).
destruct CFG0 as (C1 & C2). rewrite <- Hed in C1, C2.
pose proof (end_cond_sem E _ HG Hcond) as Hend.
rewrite Z.mod_small in Hend by (pose proof (bv_unsigned_in_range 64 (ew E A_PIN)); lia).
split; [split; [split; [|exact Hid] | exact HP]|].
- split; [|exact (conj HSA (conj HMR (conj HW (conj HB HH))))].
  apply (cfg_insert_ok MR LAWS AX E s ms L A md q (bv_unsigned (ew E A_PN)) (gbx E gs) HS HSA HMR Hq).
  + unfold A_IN. rewrite Hqa. reflexivity.
  + unfold A_IN in *. rewrite Hend, Hqa. reflexivity.
  + lia.
  + exact Hsep'.
  + intros k' sz' Hin. destruct HH as (HH1 & _). destruct (HH1 k' sz' Hin) as (_ & _ & q' & Hq' & Hq'a).
    exists q'. split; [exact Hq'|]. split; [exact Hq'a|]. intros ->. apply (Hgb k' sz' Hin). rewrite <- Hq'a, <- Hqa. reflexivity.
  + intros i Hi. change D_CFG with 1%nat. rewrite (C2 i Hi). rewrite Hlen.
    replace (ptr_addr L q + bv_unsigned (ew E A_PN) - 1024 + i) with (bv_unsigned (ew E A_PIN) + (bv_unsigned (ew E A_PN) - 1024 + i)) by lia.
    apply Hby. lia.
- split; [|exact R]. destruct HRel as (H1 & H2 & H3 & H4 & H5 & H6 & H7 & H8 & H9 & H10 & H11 & HWR).
  do 11 (split; [assumption|]). intros a Ha. apply HWR. exact (in_wrange_rcfg E (ss_mem s) a Ha).
Qed.

Lemma node_runJ : forall stop E ss ms md L A gs k s1 st,
IL E ss ms md L A (gbx E gs) k -> wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) = true ->
runJ (run_stopsU lin) stop gs ss = Some (s1, st) -> st <> RS_ecall ->
(forall ms1, IL E s1 ms1 md L A (gbx E gs) k -> realizes zsegs (mkCfg ms1 md) T) -> realizes zsegs (mkCfg ms md) T.
Proof.
intros stop E ss ms md L A gs k s1 st HI Hwr0 Hrun Hne HK.
pose proof (Inv2_factsU API _ _ _ _ _ _ _ _ (proj1 (proj1 HI))) as HG.
pose proof (wr_checkb_mono _ _ (gbL_le E _ gs HG) _ _ _ Hwr0) as Hwr.
unfold NativeWorld.Exp.DrvJ2Defs.runJ in Hrun. destruct (run_stopsU lin FUEL stop ss) as [s1a sta] eqn:Ha.
destruct (anch_eqb (ss_facts ss) (ss_facts s1a)) eqn:Han; [|discriminate].
assert (GEN : s1 = fin_drop s1a sta -> st = sta -> realizes zsegs (mkCfg ms md) T).
{ intros -> ->. apply (node_runL API AX lin E0 mem0 md0 L0 A0 gb0 STK T FUEL stop E ss ms md L A _ k s1a sta HI Hwr Han Ha Hne).
  intros ms1 HI1. apply HK. exact (IL_fin E s1a sta ms1 md L A _ k HI1). }
destruct sta as [| |why]; try (injection Hrun as <- <-; exact (GEN eq_refl eq_refl)).
destruct why as [| | | | | [a|] ofs | | | |]; try (injection Hrun as <- <-; exact (GEN eq_refl eq_refl)).
destruct (Nat.eqb a A_END && cfg_ins_okP s1a (gbL (ss_facts s1a) gs)) eqn:Hok;
  [| injection Hrun as <- <-; exact (GEN eq_refl eq_refl)].
apply andb_prop in Hok as [_ Hok].
destruct (run_stopsU lin FUEL stop (coalesce_ss (cfg_ins s1a))) as [s3 st3] eqn:Hb.
destruct (wr_checkb (ss_facts (coalesce_ss (cfg_ins s1a))) DKEEP (gbL (ss_facts (coalesce_ss (cfg_ins s1a))) gs)
  (ss_mem (coalesce_ss (cfg_ins s1a))) && anch_eqb (ss_facts (coalesce_ss (cfg_ins s1a))) (ss_facts s3)) eqn:Hc2; [|discriminate].
apply andb_prop in Hc2 as [Hwr2 Han2]. injection Hrun as <- <-.
apply (node_runL API AX lin E0 mem0 md0 L0 A0 gb0 STK T FUEL stop E ss ms md L A _ k s1a _ HI Hwr Han Ha ltac:(discriminate)).
intros ms1 HI1.
pose proof (InvL_coal API E0 mem0 md0 L0 A0 gb0 STK E _ ms1 md L A _ k (IL_ins E s1a ms1 md L A gs k HI1 Hok)) as HI2.
pose proof (Inv2_factsU API _ _ _ _ _ _ _ _ (proj1 (proj1 HI2))) as HG2.
pose proof (wr_checkb_mono _ _ (gbL_le E _ gs HG2) _ _ _ Hwr2) as Hwr2'.
apply (node_runL API AX lin E0 mem0 md0 L0 A0 gb0 STK T FUEL stop E _ ms1 md L A _ k s3 st3 HI2 Hwr2' Han2 Hb Hne).
intros ms2 HI3. apply HK. exact (IL_fin E s3 st3 ms2 md L A _ k HI3).
Qed.
End m.
Print Assumptions IL_ins.
Print Assumptions node_runJ.

End NativeWorldImage.
