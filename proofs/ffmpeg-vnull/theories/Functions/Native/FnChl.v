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
Require NativeWorld.Exp.ReaW0b.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation FR0 := (@NativeWorld.Lib.Reusable.YN1f.FR0 native_image_ctx) (only parsing).
Local Notation HS0 := (@NativeWorld.Lib.Reusable.YN08.HS0 native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation R4 := (@NativeWorld.Exp.ReaY02.R4 native_image_ctx) (only parsing).
Local Notation av_freep_holds := (@NativeWorld.FnPc.FnAvFreep.av_freep_holds native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation decode_ret := (@NativeWorld.Lib.Reusable.YN0i.decode_ret native_image_ctx) (only parsing).
Local Notation fn_ret := (@NativeWorld.FnPc.FnBase.fn_ret native_image_ctx) (only parsing).
Local Notation freep_pre := (@NativeWorld.FnPc.FnAvFreep.freep_pre native_image_ctx) (only parsing).
Local Notation h_st_ok := (@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (only parsing).
Local Notation in_img1_img := (@NativeWorld.Lib.Reusable.YN0d.in_img1_img native_image_ctx) (only parsing).
Local Notation keepr_ok := (@NativeWorld.FnPc.FnBase.keepr_ok native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation run_stopsU_sound := (@NativeWorld.Exp.DrvWSound.run_stopsU_sound native_image_ctx) (only parsing).
Local Notation writable_off_img_present := (@NativeWorld.Lib.Reusable.YN0d.writable_off_img_present native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation ztbl_ok := (@NativeWorld.ZImage.ztbl_ok native_image_ctx) (only parsing).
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
From NativeWorld.Exp Require ReaW0b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
Open Scope Z_scope.
(* FnChl: the contract of av_channel_layout_uninit (libavutil/channel_layout.c:
     if (ch->order == AV_CHANNEL_ORDER_CUSTOM) av_freep(&ch->u.map);  memset(ch, 0, sizeof ch[0]); )
   and its proof as a function-level piece.  The first NON-LEAF piece: a frame, a branch, a call, a return.
   Generated instruction runs (computations): entry -> ret on the branch that skips the call; entry -> the call of
   av_freep on the other branch; the return point of that call -> ret.  The call itself is av_freep's CONTRACT
   (the hypothesis FREEP, discharged by FnAvFreep.av_freep_ok): av_freep's code is not run here.
   Scope of this precondition: if the order is CUSTOM the map pointer is NULL (so no block is freed).  The case of
   a live map block needs the located-footprint frame lemma for free's postcondition (DESIGN.md, section 6). *)

(* ---------- helpers ---------- *)
Definition wrN (rs : smem) (b : option nat) (off n : Z) : bool :=
  existsb (fun r => obase_eqb (r_base r) b && (r_wlo r <=? off) && (off + n <=? r_whi r)) rs.
Lemma wrN_sound : forall E m rs b off n, mem_ok zsegs E m rs -> wrN rs b off n = true ->
  forall i, 0 <= i < n -> writable_at zsegs m (base_val E b + off + i).
Proof.
intros E m rs b off n HM H i Hi. unfold wrN in H. apply existsb_exists in H as (r & Hin & H).
repeat rewrite andb_true_iff in H. destruct H as ((Hb & H1) & H2).
apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2.
destruct (mem_ok_region zsegs E m rs r HM Hin) as (_ & _ & Hw & _). rewrite Hb in *.
replace (base_val E b + off + i) with (base_val E b + (off + i)) by lia. apply Hw. lia.
Qed.
(* the callee-saved registers other than sp and s0, and the FP registers, syntactically kept *)
Definition csB : list Z := [3; 4; 9; 18; 19; 20; 21; 22; 23; 24; 25; 26; 27].
Definition keepB (e S : sstate) : bool :=
  forallb (fun r => sv_eqb (sr_get (ss_regs S) (Z_to_bv 5 r)) (sr_get (ss_regs e) (Z_to_bv 5 r))) csB
  && forallb (fun n => sv_eqb (sfr_get (ss_fregs S) (Z_to_bv 5 (Z.of_nat n))) (sfr_get (ss_fregs e) (Z_to_bv 5 (Z.of_nat n)))) (seq 0 32)
  && match ss_resv S with None => true | Some _ => false end.
Lemma keepB_ok : forall E e S ms ms1, keepB e S = true -> st_okF zsegs E e ms -> st_okF zsegs E S ms1 ->
  (forall r, In r csB -> getr (ms_regs ms1) (Z_to_bv 5 r) = getr (ms_regs ms) (Z_to_bv 5 r)) /\
  (forall r, reg_get (ms_fregs ms1) r = reg_get (ms_fregs ms) r) /\ ss_resv S = None.
Proof.
intros E e S ms ms1 Hk He HS. unfold keepB in Hk. apply andb_true_iff in Hk as (Hk & Hr).
apply andb_true_iff in Hk as (Hc & Hf).
destruct (ss_resv S) eqn:HrS; [discriminate|].
pose proof (st_okF_regs_ok zsegs E e ms He) as Re. pose proof (st_okF_regs_ok zsegs E S ms1 HS) as RS.
split.
{ intros r Hin. rewrite RS, Re. pose proof (proj1 (forallb_forall _ _) Hc r Hin) as Hq. apply sv_eqb_eq in Hq. rewrite Hq. reflexivity. }
destruct HS as (Sf & _). destruct He as (Ef & _).
split; [|reflexivity].
intros r. destruct (reg_cases r) as (m & Hlt & ->). rewrite Sf, Ef.
assert (Hin : In m (seq 0 32)) by (apply in_seq; lia).
pose proof (proj1 (forallb_forall _ _) Hf m Hin) as Hq. apply sv_eqb_eq in Hq. rewrite Hq. reflexivity.
Qed.
Lemma cs_cases : forall r, callee_saved r -> r = 2 \/ r = 8 \/ In r csB.
Proof. intros r H. unfold callee_saved in H. cbn [In csB]. lia. Qed.

(* the final `ret` *)
Definition is_ret (pc : Z) : bool := match clookup ztbl pc with Some w => w =? 0x8067 | None => false end.
Lemma ret_step : forall E S ms, st_okF zsegs E S ms -> ss_resv S = None -> is_ret (ss_pc S) = true ->
  LinuxProcessSemantics.Common.Hoare.ret_ok (getr (ms_regs ms) 1) ->
  msteps zsegs ms (@mkst (fp_of ms) (ms_regs ms) (getr (ms_regs ms) 1) (ms_mem ms) (seg_rom zsegs)).
Proof.
intros E S ms HS Hrv Hr Hret.
pose proof (st_okF_mkst zsegs E S ms HS Hrv) as Hms.
unfold is_ret in Hr. destruct (clookup ztbl (ss_pc S)) as [w|] eqn:Hl; [|discriminate]. apply Z.eqb_eq in Hr. subst w.
assert (Hf : fetch_word zsegs (Z_to_bv 64 (ss_pc S)) = Some (0x00008067%bv : bv 32)).
{ rewrite <- (Z_to_bv_bv_unsigned 32 (0x00008067%bv : bv 32)). apply ztbl_ok. exact Hl. }
assert (Hst : RiscvSemantics.step zsegs ms = MachineOk (@mkst (fp_of ms) (ms_regs ms) (getr (ms_regs ms) 1) (ms_mem ms) (seg_rom zsegs))).
{ rewrite Hms at 1. rewrite (@step_jalr_x0 (fp_of ms) zsegs (ms_regs ms) _ (ms_mem ms) (seg_rom zsegs) _ 1%bv 0%bv (getr (ms_regs ms) 1) Hf
    ltac:(reflexivity) NativeWorld.Exp.ReaW0b.decode_ret eq_refl).
  change (bv_signed (0%bv : bv 12)) with 0. unfold LinuxProcessSemantics.Common.Hoare.ret_ok in Hret. rewrite Hret. reflexivity. }
pose proof HS as (_ & _ & Ssv & _).
eapply mst_step; [exact Ssv | exact Hst | apply mst_refl].
Qed.

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

(* the allocator invariant after writes to a set W of non-owned addresses *)
Lemma MR_after : forall L A (m m' : word -> option byte) md (W : Z -> Prop),
  MR L A m md -> (forall a, W a \/ ~ W a) ->
  (forall x : word, ~ W (bv_unsigned x) -> m' x = m x) ->
  (forall a, W a -> ~ owned B L A a) ->
  (forall a, W a -> a < alloc_ceiling -> writable_at zsegs m' a) ->
  MR L A m' md.
Proof.
intros L A m m' md W HMR Hdec Hfr Hno Hwr. destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh & Hlz & Hmat).
pose proof YM05.alloc_ceiling_val as ACV.
eapply (mr_frame B MR LAWS L A m m' md md HMR).
- intros a Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho) as Hlow.
  unfold mbyte. rewrite Hfr; [reflexivity|]. rewrite u64_id by lia. intros Hin. exact (Hno a Hin Ho).
- intros a Ho [b Hb]. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho) as Hlow.
  exists b. rewrite Hfr; [exact Hb|]. rewrite u64_id by lia. intros Hin. exact (Hno a Hin Ho).
- intros pb n i Hin Hi. destruct (mr_blocks B MR LAWS L A m md pb n i HMR Hin Hi) as ([b Hb] & Hlo & Hhi & _).
  destruct (Hdec (ptr_addr L pb + i)) as [Hw|Hn].
  + apply (NativeWorld.Lib.Reusable.YN0d.writable_off_img_present m'); [lia | | apply Hwr; [exact Hw | lia]].
    intros X. exact (ax_blocks_img AX L A m md pb n i HMR Hin Hi (NativeWorld.Lib.Reusable.YN0d.in_img1_img _ X)).
  + exists b. rewrite Hfr; [exact Hb|]. rewrite u64_id by lia. exact Hn.
- reflexivity.
- exact Hh.
- exact Hlz.
- exact Hmat.
- reflexivity.
Qed.

(* ---------- the contract ---------- *)
Definition chl_order (ord : word) : word := sext 64 (bv_extract 0 32 ord).   (* int order, as the lw reads it *)
(* a0 = ch; the 24 bytes of *ch are writable user memory, its first 4 bytes hold ord and the 8 bytes at ch + 8 hold
   q; 16 bytes of stack below sp are writable, above the allocator's ceiling and apart from *ch; if the order is
   AV_CHANNEL_ORDER_CUSTOM (2), the map pointer q is NULL *)
Definition chl_pre {fx : FPState} (L : layout) (A : astate) (regs : bvmap 5 word) (mem : word -> option byte) (md : Model)
  (ch : Z) (ord q : word) : Prop :=
  frm_zero fp_csr /\ getr regs 10 = Z_to_bv 64 ch /\ 0 <= ch /\ ch + 24 <= 2 ^ 64 /\
  (forall i, 0 <= i < 24 -> writable_at zsegs mem (ch + i)) /\
  (forall i, 0 <= i < 24 -> ~ owned B L A (ch + i)) /\
  (forall i, 0 <= i < 4 -> mbyte zsegs mem (ch + i) = Some (byte_of_word ord i)) /\
  word_mem zsegs mem (ch + 8) (bv_unsigned q) /\
  MR L A mem md /\ LinuxProcessSemantics.Common.Hoare.ret_ok (getr regs 1) /\
  alloc_ceiling + 16 <= spZ regs /\ (forall a, spZ regs - 16 <= a < spZ regs -> writable_at zsegs mem a) /\
  (ch + 24 <= spZ regs - 16 \/ spZ regs <= ch) /\
  (chl_order ord = Z_to_bv 64 2 -> bv_unsigned q = 0).
(* back at ra: callee-saved registers and sp as at entry, FP state kept, the allocator invariant holds; layout,
   allocator state and model unchanged (no block added or removed, no allocator request); memory is the entry's
   outside *ch and the 16 bytes of frame; the 24 bytes of *ch are zero and writable *)
Definition chl_post {fx : FPState} (L : layout) (A : astate) (regs : bvmap 5 word) (mem : word -> option byte) (md : Model)
  (ch : Z) (fx' : FPState) (L' : layout) (A' : astate) (regs' : bvmap 5 word) (mem' : word -> option byte)
  (md' : Model) : Prop :=
  fp_kept fx fx' /\ MR L' A' mem' md' /\ regs_preserved regs regs' /\ L' = L /\ A' = A /\ md' = md /\
  (forall x : word, ~ (ch <= bv_unsigned x < ch + 24) -> ~ (spZ regs - 16 <= bv_unsigned x < spZ regs) -> mem' x = mem x) /\
  (forall i, 0 <= i < 24 -> mbyte zsegs mem' (ch + i) = Some (Z_to_bv 8 0) /\ writable_at zsegs mem' (ch + i)).
Definition chl_holds (pc : Z) : Prop :=
  forall (fx : FPState) L A regs mem md ch ord q, @chl_pre fx L A regs mem md ch ord q ->
  SR zsegs (mkCfg (@mkst fx regs (Z_to_bv 64 pc) mem (seg_rom zsegs)) md)
    (fun c' => exists fx' L' A' regs' mem' md', c' = (@NativeWorld.FnPc.FnBase.fn_ret native_image_ctx) fx' (getr regs 1) regs' mem' md' /\
       @chl_post fx L A regs mem md ch fx' L' A' regs' mem' md').

(* ---------- the instruction runs (generated: computations, checked by the kernel) ---------- *)
Definition chl_M : smem :=
  [YP09.mkRegion (Some 2%nat) (-16) 0 (-16) 0 [];
   YP09.mkRegion (Some 10%nat) 0 24 0 24 [mkChunk 0 (CVal 4 (SOff 200 0)); mkChunk 8 (CVal 8 (SOff 201 0))]].
Definition chl_M3 : smem :=
  [YP09.mkRegion (Some 2%nat) 0 16 0 0 [mkChunk 0 (CVal 8 (SOff 200 0)); mkChunk 8 (CVal 8 (SOff 201 0))];
   YP09.mkRegion (Some 8%nat) 0 24 0 24 []].
Definition cA : acond := mkAC BC_NE (SExt true 32 (SOff 200 0)) (SLit 2).
Definition cB : acond := mkAC BC_EQ (SExt true 32 (SOff 200 0)) (SLit 2).
Definition nostop (s : sstate) : bool := false.
(* run A: order <> CUSTOM, entry -> ret *)
Definition chlA_chk {fx : FPState} (pc : Z) : bool :=
  let e := h_head pc chl_M in
  let '(s1, st) := run_stopsU false 32 nostop (add_cond e cA) in
  match st with
  | RS_stopped (SR_jalr t) => sv_eqb t (SOff 1 0) && keepr e s1 && is_ret (ss_pc s1) &&
      zero_check zsegs (ss_mem s1) (SOff 10 0) 24 && wrN (ss_mem s1) (Some 10%nat) 0 24
  | _ => false
  end.
(* run B: order = CUSTOM, entry -> the call of av_freep *)
Definition chlB_chk {fx : FPState} (pc callee ret1 : Z) : bool :=
  let e := h_head pc chl_M in
  let '(s1, st) := run_stopsU false 32 (fun s => ss_pc s =? callee) (add_cond e cB) in
  match st with
  | RS_running => (ss_pc s1 =? callee) && keepB e s1 &&
      sv_eqb (sr_get (ss_regs s1) 10) (SOff 10 8) && sv_eqb (sr_get (ss_regs s1) 1) (SLit ret1) &&
      sv_eqb (sr_get (ss_regs s1) 2) (SOff 2 (-16)) && sv_eqb (sr_get (ss_regs s1) 8) (SOff 10 0) &&
      match svword_at (ss_mem s1) (Some 10%nat) 8 with Some v => sv_eqb v (SOff 201 0) | None => false end &&
      match svword_at (ss_mem s1) (Some 2%nat) (-16) with Some v => sv_eqb v (SOff 8 0) | None => false end &&
      match svword_at (ss_mem s1) (Some 2%nat) (-8) with Some v => sv_eqb v (SOff 1 0) | None => false end &&
      wrN (ss_mem s1) (Some 10%nat) 0 24 && bv_eqb (v_jalr (Z_to_bv 64 ret1) 0) (Z_to_bv 64 ret1)
  | _ => false
  end.
(* run C: the return point of the call -> ret *)
Definition chlC_chk {fx : FPState} (ret1 : Z) : bool :=
  let e := h_head ret1 chl_M3 in
  let '(s1, st) := run_stopsU false 32 nostop e in
  match st with
  | RS_stopped (SR_jalr t) => sv_eqb t (SOff 201 0) && keepB e s1 && is_ret (ss_pc s1) &&
      sv_eqb (sr_get (ss_regs s1) 1) (SOff 201 0) &&
      sv_eqb (sr_get (ss_regs s1) 2) (SOff 2 16) && sv_eqb (sr_get (ss_regs s1) 8) (SOff 200 0) &&
      zero_check zsegs (ss_mem s1) (SOff 8 0) 24 && wrN (ss_mem s1) (Some 8%nat) 0 24
  | _ => false
  end.
Lemma chl_runs_ok : forall fx : FPState,
  @chlA_chk fx AV_CHL_UNINIT = true /\ @chlB_chk fx AV_CHL_UNINIT AV_FREEP AV_CHL_UNINIT_RET1 = true /\
  @chlC_chk fx AV_CHL_UNINIT_RET1 = true.
Proof. intros fx. vm_compute. repeat split. Qed.
End c.

Section p. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis FREEP : av_freep_holds API AV_FREEP.          (* the callee's contract *)

Theorem av_chl_uninit_ok : chl_holds API AV_CHL_UNINIT.
Proof.
intros fx L A regs mem md ch ord q (Hfrm & Ha0 & Hc0 & Hc24 & Hwr & Hno & Hord & Hq & HMR & Hret & Hsp & Hstk & Hdis & Hcust).
destruct (chl_runs_ok fx) as (HA & HB & _).
pose proof YM05.alloc_ceiling_val as ACV.
pose proof (u64_range (getr regs 2%bv)) as Hsp64. fold (spZ regs) in Hsp64.
set (xs := fun i : nat => match i with O => ord | _ => q end).
set (E := h_env regs fp_regs xs).
set (e := h_head AV_CHL_UNINIT chl_M).
set (ms := mkst regs (Z_to_bv 64 AV_CHL_UNINIT) mem (seg_rom zsegs)).
assert (Hb2 : base_val E (Some 2%nat) = spZ regs).
{ cbn [base_val]. unfold E. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). reflexivity. }
assert (Hb10 : base_val E (Some 10%nat) = ch).
{ cbn [base_val]. unfold E. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity). rewrite Ha0. apply u64_id. lia. }
assert (Hx0 : sv_denot E (SOff 200 0) = ord) by (rewrite denot_off0; exact (h_ew_x regs fp_regs xs 0)).
assert (Hx1 : sv_denot E (SOff 201 0) = q) by (rewrite denot_off0; exact (h_ew_x regs fp_regs xs 1)).
assert (HM : mem_ok zsegs E mem chl_M).
{ split; [reflexivity|]. split.
  - constructor; [|constructor; [|constructor]].
    + unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite Hb2.
      split; [lia|]. split; [lia|]. split; [intros o Ho; apply Hstk; lia | constructor].
    + unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite Hb10.
      split; [lia|]. split; [lia|]. split; [intros o Ho; apply Hwr; exact Ho|].
      constructor; [|constructor; [|constructor]].
      * intros i Hi. change (c_len (mkChunk 0 (CVal 4 (SOff 200 0)))) with 4 in Hi. cbn [c_off c_val].
        exists (byte_of_word ord i). split; [cbn [cbyte]; rewrite Hx0; reflexivity|].
        replace (ch + 0 + i) with (ch + i) by lia. exact (Hord i Hi).
      * intros i Hi. change (c_len (mkChunk 8 (CVal 8 (SOff 201 0)))) with 8 in Hi. cbn [c_off c_val].
        exists (byte_of_word q i). split; [cbn [cbyte]; rewrite Hx1; reflexivity|].
        replace (ch + 8 + i) with (ch + 8 + Z.of_nat (Z.to_nat i)) by lia. rewrite (Hq (Z.to_nat i)) by lia. f_equal.
        rewrite le_byte_of_word by lia. f_equal. lia.
  - cbn [pairwise_disjoint all_disjoint chl_M]. split; [split; [|exact I]|split; exact I].
    unfold extent_disjoint. cbn [r_base r_lo r_hi]. rewrite Hb2, Hb10. lia. }
pose proof (h_st_ok AV_CHL_UNINIT chl_M xs regs mem Hfrm HM) as HS0. fold E e ms in HS0.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh & Hlz & Hmat).
set (x := sv_denot E (SExt true 32 (SOff 200 0))).
assert (Hxo : x = chl_order ord).
{ unfold x. change (sv_denot E (SExt true 32 (SOff 200 0))) with (sext 64 (bv_extract 0 32 (sv_denot E (SOff 200 0)))).
  rewrite Hx0. reflexivity. }
(* the writes of a run from the entry head stay in the frame and in the layout *)
assert (FR0 : forall m1, frame_of E chl_M mem m1 -> forall y : word, ~ (ch <= bv_unsigned y < ch + 24) ->
  ~ (spZ regs - 16 <= bv_unsigned y < spZ regs) -> m1 y = mem y).
{ intros m1 Hfr y H1 H2. apply Hfr. intros (r & Hin & Hr).
  destruct Hin as [<-|[<-|[]]]; cbn [r_base r_wlo r_whi] in Hr; rewrite ?Hb2, ?Hb10 in Hr; lia. }
assert (MRW : forall m1, (forall y : word, ~ (ch <= bv_unsigned y < ch + 24) -> ~ (spZ regs - 16 <= bv_unsigned y < spZ regs) -> m1 y = mem y) ->
  (forall i, 0 <= i < 24 -> writable_at zsegs m1 (ch + 0 + i)) -> MR L A m1 md).
{ intros m1 Hf1 Hw1.
  apply (MR_after API AX L A mem m1 md (fun a => ch <= a < ch + 24 \/ spZ regs - 16 <= a < spZ regs) HMR).
  - intros a. lia.
  - intros y Hy. apply Hf1; lia.
  - intros a [Ha|Ha]; [replace a with (ch + (a - ch)) by lia; apply Hno; lia|].
    intros Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho). lia.
  - intros a [Ha|Ha] Hlow; [replace a with (ch + 0 + (a - ch)) by lia; apply Hw1; lia | lia]. }
destruct (bv_eqb x (Z_to_bv 64 2)) eqn:Hbr.
2:{ (* ---------- order <> CUSTOM: one run to the ret ---------- *)
  assert (HSA : st_okF zsegs E (add_cond e cA) ms).
  { apply st_okF_add_cond; [exact HS0|]. cbn [branch_taken]. fold x. change (sv_denot E (SLit 2)) with (Z_to_bv 64 2).
    rewrite Hbr. reflexivity. }
  unfold chlA_chk in HA. fold e in HA.
  destruct (run_stopsU false 32 nostop (add_cond e cA)) as [s1 st] eqn:Hrun.
  destruct st as [| |why]; try discriminate HA. destruct why; try discriminate HA.
  repeat rewrite andb_true_iff in HA. destruct HA as ((((Ht & Hkeep) & Hisret) & Hzero) & Hw24).
  destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 32 nostop E _ s1 _ ms HSA Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr).
  cbv beta iota in HS1.
  destruct (keepr_ok E e s1 ms ms1 Hkeep HS0 HS1) as (Hra1 & Hpres & Hfp & Hrv).
  change (ms_regs ms) with regs in Hra1, Hpres. change (ms_fregs ms) with fp_regs in Hfp.
  change (ms_mem ms) with mem in Hfr. change (ss_mem (add_cond e cA)) with chl_M in Hfr.
  pose proof (ret_step E s1 ms1 HS1 Hrv Hisret ltac:(rewrite Hra1; exact Hret)) as Hms2.
  apply (SR_msteps zsegs ms _ md _ Hh Hlz (msteps_trans zsegs _ _ _ Hms Hms2)).
  apply SR_ret.
  exists (fp_of ms1), L, A, (ms_regs ms1), (ms_mem ms1), md.
  split; [unfold NativeWorld.FnPc.FnBase.fn_ret; rewrite Hra1; reflexivity|].
  pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & _).
  pose proof (FR0 _ Hfr) as Hfr1.
  pose proof (zero_check_sound zsegs E (ms_mem ms1) (ss_mem s1) (SOff 10 0) 24 HM1 Hzero) as Hz.
  rewrite denot_off0 in Hz. change (bv_unsigned (ew E 10)) with (base_val E (Some 10%nat)) in Hz. rewrite Hb10 in Hz.
  pose proof (wrN_sound E (ms_mem ms1) (ss_mem s1) (Some 10%nat) 0 24 HM1 Hw24) as Hw. rewrite Hb10 in Hw.
  split; [split; [exact Hfrm1 | exact Hfp]|].
  split; [exact (MRW _ Hfr1 Hw)|].
  split; [exact Hpres|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfr1|].
  intros i Hi. split; [exact (Hz i Hi) | replace (ch + i) with (ch + 0 + i) by lia; exact (Hw i Hi)]. }
(* ---------- order = CUSTOM: run to the call, av_freep's contract, run from the return point to the ret ---------- *)
assert (Hq0 : bv_unsigned q = 0) by (apply Hcust; rewrite <- Hxo; apply bv_eqb_eq; exact Hbr).
assert (HSB : st_okF zsegs E (add_cond e cB) ms).
{ apply st_okF_add_cond; [exact HS0|]. cbn [branch_taken]. fold x. change (sv_denot E (SLit 2)) with (Z_to_bv 64 2). exact Hbr. }
unfold chlB_chk in HB. fold e in HB.
destruct (run_stopsU false 32 (fun s => ss_pc s =? AV_FREEP) (add_cond e cB)) as [s1 st] eqn:Hrun.
destruct st; try discriminate HB.
repeat rewrite andb_true_iff in HB.
destruct HB as ((((((((((Hpc & Hkeep) & H10) & H1) & H2) & H8) & Hm10) & Hm16) & Hm8) & Hw24) & Hjr).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in H10. apply sv_eqb_eq in H1. apply sv_eqb_eq in H2. apply sv_eqb_eq in H8.
destruct (svword_at (ss_mem s1) (Some 10%nat) 8) as [v|] eqn:Hsv10; [|discriminate Hm10]. apply sv_eqb_eq in Hm10. subst v.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-16)) as [v|] eqn:Hsv16; [|discriminate Hm16]. apply sv_eqb_eq in Hm16. subst v.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-8)) as [v|] eqn:Hsv8; [|discriminate Hm8]. apply sv_eqb_eq in Hm8. subst v.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 32 _ E _ s1 _ ms HSB Hrun) as (msB & Hms & HS1 & Hsk & Hfr).
cbv beta iota in HS1.
destruct (keepB_ok E e s1 ms msB Hkeep HS0 HS1) as (HcsB & HfpB & Hrv).
change (ms_regs ms) with regs in HcsB. change (ms_fregs ms) with fp_regs in HfpB.
change (ms_mem ms) with mem in Hfr. change (ss_mem (add_cond e cB)) with chl_M in Hfr.
pose proof (st_okF_mkst zsegs E s1 msB HS1 Hrv) as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_regs_ok zsegs E s1 msB HS1) as RB.
pose proof HS1 as (_ & _ & _ & _ & HfrmB & _ & _ & HMB & _).
set (regsB := ms_regs msB) in *. set (memB := ms_mem msB) in *.
assert (GB10 : getr regsB 10%bv = Z_to_bv 64 (ch + 8)).
{ rewrite (RB 10%bv). change (sr_get (ss_regs s1) 10%bv) with (sr_get (ss_regs s1) 10). rewrite H10. cbn [sv_denot].
  change (bv_unsigned (ew E 10)) with (base_val E (Some 10%nat)). rewrite Hb10. reflexivity. }
assert (GB1 : getr regsB 1%bv = Z_to_bv 64 AV_CHL_UNINIT_RET1).
{ rewrite (RB 1%bv). change (sr_get (ss_regs s1) 1%bv) with (sr_get (ss_regs s1) 1). rewrite H1. reflexivity. }
assert (GB2 : getr regsB 2%bv = Z_to_bv 64 (spZ regs - 16)).
{ rewrite (RB 2%bv). change (sr_get (ss_regs s1) 2%bv) with (sr_get (ss_regs s1) 2). rewrite H2. cbn [sv_denot].
  change (bv_unsigned (ew E 2)) with (base_val E (Some 2%nat)). rewrite Hb2. f_equal. }
assert (GB8 : getr regsB 8%bv = Z_to_bv 64 ch).
{ rewrite (RB 8%bv). change (sr_get (ss_regs s1) 8%bv) with (sr_get (ss_regs s1) 8). rewrite H8, denot_off0.
  unfold E. rewrite h_ew_r by lia. replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity). exact Ha0. }
pose proof (FR0 _ Hfr) as HfrB.
pose proof (wrN_sound E memB (ss_mem s1) (Some 10%nat) 0 24 HMB Hw24) as HwB. rewrite Hb10 in HwB.
pose proof (MRW _ HfrB HwB) as HMRB.
pose proof (svword_at_sound zsegs E memB (ss_mem s1) _ _ _ HMB Hsv10) as HqB. rewrite Hb10, Hx1 in HqB.
pose proof (svword_at_sound zsegs E memB (ss_mem s1) _ _ _ HMB Hsv16) as Hs0B. rewrite Hb2, denot_off0 in Hs0B.
pose proof (svword_at_sound zsegs E memB (ss_mem s1) _ _ _ HMB Hsv8) as HraB. rewrite Hb2, denot_off0 in HraB.
assert (E8 : ew E 8 = getr regs 8%bv).
{ unfold E. rewrite h_ew_r by lia. replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). reflexivity. }
assert (E1 : ew E 1 = getr regs 1%bv).
{ unfold E. rewrite h_ew_r by lia. replace (Z_to_bv 5 (Z.of_nat 1)) with (1%bv : reg) by (apply bv_eq; reflexivity). reflexivity. }
rewrite E8 in Hs0B. rewrite E1 in HraB.
assert (HpreF : (@NativeWorld.FnPc.FnAvFreep.freep_pre native_image_ctx) rc API (fp_of msB) L A regsB memB md (ch + 8) q).
{ split; [exact HfrmB|]. split; [exact GB10|]. split; [lia|]. split; [lia|].
  split; [intros i Hi; replace (ch + 8 + i) with (ch + 0 + (8 + i)) by lia; apply HwB; lia|].
  split; [intros i Hi; replace (ch + 8 + i) with (ch + (8 + i)) by lia; apply Hno; lia|].
  split; [exact HqB|]. split; [exact HMRB|]. split; [rewrite GB1; apply bv_eqb_eq; exact Hjr|]. left. exact Hq0. }
apply (SR_msteps zsegs ms msB md _ Hh Hlz Hms). rewrite Hshape. fold regsB memB.
eapply SR_bind; [exact (FREEP (fp_of msB) L A regsB memB md (ch + 8) q HpreF)|].
intros c' (fx' & L' & A' & regs' & mem' & md' & -> & (Hfk & Hfz) & HMR' & Hpres' & Hbr').
destruct Hbr' as [(_ & -> & -> & -> & Hfr' & Hz') | (pq & nq & regs1 & mem1 & tr & Hin & Hqa & _)].
2:{ exfalso. destruct (mr_blocks_range B MR LAWS L A memB md pq nq HMRB Hin) as (Hlo & _). lia. }
unfold NativeWorld.FnPc.FnBase.fn_ret. rewrite GB1.
(* the return point: a fresh head over the state the contract returned *)
destruct (chl_runs_ok fx') as (_ & _ & HC).
set (xs3 := fun i : nat => match i with O => getr regs 8%bv | _ => getr regs 1%bv end).
set (E3 := h_env regs' (@fp_regs fx') xs3).
set (e3 := h_head AV_CHL_UNINIT_RET1 chl_M3).
assert (G2' : getr regs' 2%bv = Z_to_bv 64 (spZ regs - 16)).
{ pose proof (Hpres' 2 ltac:(unfold callee_saved; lia)) as H.
  replace (Z_to_bv 5 2) with (2%bv : reg) in H by (apply bv_eq; reflexivity). rewrite H. exact GB2. }
assert (G8' : getr regs' 8%bv = Z_to_bv 64 ch).
{ pose proof (Hpres' 8 ltac:(unfold callee_saved; lia)) as H.
  replace (Z_to_bv 5 8) with (8%bv : reg) in H by (apply bv_eq; reflexivity). rewrite H. exact GB8. }
assert (Hb2' : base_val E3 (Some 2%nat) = spZ regs - 16).
{ cbn [base_val]. unfold E3. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). rewrite G2'. apply u64_id. lia. }
assert (Hb8' : base_val E3 (Some 8%nat) = ch).
{ cbn [base_val]. unfold E3. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite G8'. apply u64_id. lia. }
assert (Hmb' : forall a, 0 <= a < 2 ^ 64 -> ~ (ch + 8 <= a < ch + 16) ->
  mbyte zsegs mem' a = mbyte zsegs memB a /\ (writable_at zsegs memB a -> writable_at zsegs mem' a)).
{ intros a Ha Hn.
  destruct (mem_eq_at memB mem' a (Hfr' (Z_to_bv 64 a) ltac:(rewrite u64_id by lia; lia))) as [M1 M2].
  split; [exact M1 | apply M2]. }
assert (HM3 : mem_ok zsegs E3 mem' chl_M3).
{ split; [reflexivity|]. split.
  - constructor; [|constructor; [|constructor]].
    + unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite Hb2'.
      split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
      constructor; [|constructor; [|constructor]].
      * intros i Hi. change (c_len (mkChunk 0 (CVal 8 (SOff 200 0)))) with 8 in Hi. cbn [c_off c_val].
        exists (byte_of_word (getr regs 8%bv) i). split.
        { cbn [cbyte]. rewrite denot_off0. unfold E3. rewrite (h_ew_x regs' _ xs3 0). reflexivity. }
        rewrite (proj1 (Hmb' (spZ regs - 16 + 0 + i) ltac:(lia) ltac:(lia))).
        replace (spZ regs - 16 + 0 + i) with (spZ regs + -16 + Z.of_nat (Z.to_nat i)) by lia.
        rewrite (Hs0B (Z.to_nat i)) by lia. f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
      * intros i Hi. change (c_len (mkChunk 8 (CVal 8 (SOff 201 0)))) with 8 in Hi. cbn [c_off c_val].
        exists (byte_of_word (getr regs 1%bv) i). split.
        { cbn [cbyte]. rewrite denot_off0. unfold E3. rewrite (h_ew_x regs' _ xs3 1). reflexivity. }
        rewrite (proj1 (Hmb' (spZ regs - 16 + 8 + i) ltac:(lia) ltac:(lia))).
        replace (spZ regs - 16 + 8 + i) with (spZ regs + -8 + Z.of_nat (Z.to_nat i)) by lia.
        rewrite (HraB (Z.to_nat i)) by lia. f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
    + unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite Hb8'.
      split; [lia|]. split; [lia|]. split; [|constructor].
      intros o Ho. destruct (Z_le_dec 8 o) as [H8o|H8o]; [destruct (Z_lt_dec o 16) as [H16|H16]|].
      * replace (ch + o) with (ch + 8 + (o - 8)) by lia. exact (proj2 (Hz' (o - 8) ltac:(lia))).
      * apply (proj2 (Hmb' (ch + o) ltac:(lia) ltac:(lia))). replace (ch + o) with (ch + 0 + o) by lia. apply HwB. lia.
      * apply (proj2 (Hmb' (ch + o) ltac:(lia) ltac:(lia))). replace (ch + o) with (ch + 0 + o) by lia. apply HwB. lia.
  - cbn [pairwise_disjoint all_disjoint chl_M3]. split; [split; [|exact I]|split; exact I].
    unfold extent_disjoint. cbn [r_base r_lo r_hi]. rewrite Hb2', Hb8'. lia. }
pose proof ((@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) fx' AV_CHL_UNINIT_RET1 chl_M3 xs3 regs' mem' Hfk HM3) as HS3. fold E3 e3 in HS3.
set (ms3 := @mkst fx' regs' (Z_to_bv 64 AV_CHL_UNINIT_RET1) mem' (seg_rom zsegs)) in *.
unfold chlC_chk in HC. fold e3 in HC.
destruct (run_stopsU false 32 nostop e3) as [s4 st4] eqn:Hrun3.
destruct st4 as [| |why]; try discriminate HC. destruct why; try discriminate HC.
repeat rewrite andb_true_iff in HC. destruct HC as (((((((Ht & Hkeep3) & Hisret) & H1') & H2') & H8') & Hzero) & Hw24').
apply sv_eqb_eq in H1'. apply sv_eqb_eq in H2'. apply sv_eqb_eq in H8'.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 32 nostop E3 e3 s4 _ ms3 HS3 Hrun3) as (ms4 & Hms3 & HS4 & Hsk3 & Hfr3).
cbv beta iota in HS4.
destruct (keepB_ok E3 e3 s4 ms3 ms4 Hkeep3 HS3 HS4) as (Hcs4 & Hfp4 & Hrv4).
change (ms_regs ms3) with regs' in Hcs4. change (ms_fregs ms3) with (@fp_regs fx') in Hfp4. change (ms_mem ms3) with mem' in Hfr3.
pose proof (st_okF_regs_ok zsegs E3 s4 ms4 HS4) as R4.
assert (G41 : getr (ms_regs ms4) 1%bv = getr regs 1%bv).
{ rewrite (R4 1%bv). change (sr_get (ss_regs s4) 1%bv) with (sr_get (ss_regs s4) 1). rewrite H1', denot_off0.
  exact (h_ew_x regs' _ xs3 1). }
assert (G42 : getr (ms_regs ms4) 2%bv = getr regs 2%bv).
{ rewrite (R4 2%bv). change (sr_get (ss_regs s4) 2%bv) with (sr_get (ss_regs s4) 2). rewrite H2'. cbn [sv_denot].
  change (bv_unsigned (ew E3 2)) with (base_val E3 (Some 2%nat)). rewrite Hb2'.
  replace (spZ regs - 16 + 16) with (spZ regs) by lia. unfold spZ. apply Z_to_bv_bv_unsigned. }
assert (G48 : getr (ms_regs ms4) 8%bv = getr regs 8%bv).
{ rewrite (R4 8%bv). change (sr_get (ss_regs s4) 8%bv) with (sr_get (ss_regs s4) 8). rewrite H8', denot_off0.
  exact (h_ew_x regs' _ xs3 0). }
pose proof (ret_step E3 s4 ms4 HS4 Hrv4 Hisret ltac:(rewrite G41; exact Hret)) as Hms4.
apply (SR_msteps zsegs ms3 _ md _ Hh Hlz (msteps_trans zsegs _ _ _ Hms3 Hms4)).
apply SR_ret.
exists (fp_of ms4), L, A, (ms_regs ms4), (ms_mem ms4), md.
split; [unfold NativeWorld.FnPc.FnBase.fn_ret; rewrite G41; reflexivity|].
pose proof HS4 as (_ & _ & _ & _ & Hfrm4 & _ & _ & HM4 & _).
assert (Hfr4 : forall y : word, ~ (ch <= bv_unsigned y < ch + 24) -> ms_mem ms4 y = mem' y).
{ intros y H1y. apply Hfr3. intros (r & Hin & Hr).
  destruct Hin as [<-|[<-|[]]]; cbn [r_base r_wlo r_whi] in Hr; rewrite ?Hb2', ?Hb8' in Hr; lia. }
pose proof (zero_check_sound zsegs E3 (ms_mem ms4) (ss_mem s4) (SOff 8 0) 24 HM4 Hzero) as Hz4.
rewrite denot_off0 in Hz4. change (bv_unsigned (ew E3 8)) with (base_val E3 (Some 8%nat)) in Hz4. rewrite Hb8' in Hz4.
pose proof (wrN_sound E3 (ms_mem ms4) (ss_mem s4) (Some 8%nat) 0 24 HM4 Hw24') as Hw4. rewrite Hb8' in Hw4.
split.
{ split; [exact Hfrm4|]. intros r. change (reg_get (ms_fregs ms4) r = reg_get (@fp_regs fx) r).
  rewrite (Hfp4 r), (Hfz r). exact (HfpB r). }
split.
{ apply (MR_after API AX L A mem' (ms_mem ms4) md (fun a => ch <= a < ch + 24) HMR').
  - intros a. lia.
  - exact Hfr4.
  - intros a Ha. replace a with (ch + (a - ch)) by lia. apply Hno. lia.
  - intros a Ha _. replace a with (ch + 0 + (a - ch)) by lia. apply Hw4. lia. }
split.
{ intros r Hr. destruct (cs_cases r Hr) as [->|[->|Hin]].
  - replace (Z_to_bv 5 2) with (2%bv : reg) by (apply bv_eq; reflexivity). exact G42.
  - replace (Z_to_bv 5 8) with (8%bv : reg) by (apply bv_eq; reflexivity). exact G48.
  - rewrite (Hcs4 r Hin), (Hpres' r Hr). exact (HcsB r Hin). }
split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
split.
{ intros y H1y H2y. rewrite (Hfr4 y H1y), (Hfr' y ltac:(lia)). exact (HfrB y H1y H2y). }
intros i Hi. split; [exact (Hz4 i Hi) | replace (ch + i) with (ch + 0 + i) by lia; exact (Hw4 i Hi)].
Qed.
End p.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
