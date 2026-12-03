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
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HS0 := (@NativeWorld.Lib.Reusable.YN08.HS0 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation MR_after := (@NativeWorld.FnPc.FnChl.MR_after native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation h_st_ok := (@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (only parsing).
Local Notation hrange := (@NativeWorld.FnPc.FnForm2.hrange native_image_ctx) (only parsing).
Local Notation hsame := (@NativeWorld.FnPc.FnForm2.hsame native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation keepr_ok := (@NativeWorld.FnPc.FnBase.keepr_ok native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation mem_ok_one := (@NativeWorld.FnPc.FnBase.mem_ok_one native_image_ctx) (only parsing).
Local Notation ns_ok := (@NativeWorld.FnPc.FnSiteG.ns_ok native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
Local Notation ret_step := (@NativeWorld.FnPc.FnChl.ret_step native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation run_stopsU_sound := (@NativeWorld.Exp.DrvWSound.run_stopsU_sound native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation vis_eq := (@NativeWorld.FnPc.FnSiteG.vis_eq native_image_ctx) (only parsing).
Local Notation wrN_sound := (@NativeWorld.FnPc.FnChl.wrN_sound native_image_ctx) (only parsing).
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
(* FnLogLevel (2026-11-13, site-rules job): av_log_set_level (libavutil/log.c: av_log_level = level) as a SUMMARY
   contract, its proof against the code (the fn-pieces method: one generated instruction run entry -> ret, checked
   by computation, then the concrete ret step), and its site adapter for the generic call rule FnSiteG.gsite.
   The contract names no address: S_log_set_level takes the address of av_log_level; av_log_set_level_ok proves it
   for this binary's addresses. *)
Definition AV_LOG_SET_LEVEL : Z := 0x81174.
Definition AV_LOG_LEVEL : Z := 0x1f1dc0.

(* the low four bytes of w at a *)
Definition hlow4 (h : hstate) (a : Z) (w : word) : Prop :=
  forall i, 0 <= i < 4 -> mbyte zsegs (h_mem h) (a + i) = Some (byte_of_word w i).
(* stack 0; a0 = level; footprint and precondition: the 4 bytes at lvl are writable user memory; at return: no
   allocator request, memory unchanged outside the 4 bytes, which hold the low half of level and stay writable *)
Definition S_log_set_level (lvl : Z) : scontract Z :=
  SC 0 (fun lv => [lv]) (fun _ _ x => rng lvl 4 x)
     (fun h _ => hrange h lvl 4)
     (fun h lv h' _ => hsame (rng lvl 4) h h' /\ hlow4 h' lvl (Z_to_bv 64 lv) /\
                       (forall i, 0 <= i < 4 -> writable_at zsegs (h_mem h') (lvl + i)))
     s_noexit.

(* the symbolic value of the 4-byte slot at base b, offset o *)
Definition is_val4 (o : Z) (c : chunk) : bool := (c_off c =? o) && match c_val c with CVal w _ => N.eqb w 4 | _ => false end.
Definition val4_at (rs : smem) (b : option nat) (o : Z) : option sv :=
  match List.find (fun r => obase_eqb (r_base r) b && existsb (is_val4 o) (r_chunks r)) rs with
  | Some r => match List.find (is_val4 o) (r_chunks r) with
              | Some c => match c_val c with CVal _ v => Some v | _ => None end
              | None => None
              end
  | None => None
  end.
Lemma val4_at_sound : forall E m rs b o v, mem_ok zsegs E m rs -> val4_at rs b o = Some v ->
  forall i, 0 <= i < 4 -> mbyte zsegs m (base_val E b + o + i) = Some (byte_of_word (sv_denot E v) i).
Proof.
intros E m rs b o v HM H i Hi. unfold val4_at in H.
destruct (List.find _ rs) as [r|] eqn:Hr; [|discriminate].
apply find_some in Hr as [Hin Hc]. apply andb_prop in Hc as [Hb _]. apply obase_eqb_eq in Hb.
destruct (List.find (is_val4 o) (r_chunks r)) as [c|] eqn:Hcf; [|discriminate].
apply find_some in Hcf as [Hcin Hcc]. unfold is_val4 in Hcc. apply andb_prop in Hcc as [Ho Hv]. apply Z.eqb_eq in Ho.
destruct (c_val c) as [w v0 | ? | ? | ? ? ?] eqn:Hcv; try discriminate. apply N.eqb_eq in Hv. subst w. injection H as ->.
destruct (mem_ok_region zsegs E m rs r HM Hin) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch.
specialize (Hch c Hcin). rewrite Hb in Hch.
destruct (Hch i) as (b0 & Hb1 & Hb2). { unfold c_len. rewrite Hcv. cbn [cv_len]. lia. }
rewrite Hcv in Hb1. cbn [cbyte] in Hb1. injection Hb1 as <-. rewrite Ho in Hb2. exact Hb2.
Qed.
Lemma wrN_in : forall E rs b off n, wrN rs b off n = true -> forall i, 0 <= i < n -> in_wrange E rs (base_val E b + off + i).
Proof.
intros E rs b off n H i Hi. unfold wrN in H. apply existsb_exists in H as (r & Hin & H).
repeat rewrite andb_true_iff in H. destruct H as ((Hb & H1) & H2).
apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2.
exists r. split; [exact Hin|]. rewrite Hb. lia.
Qed.

(* ---------- the instruction run (generated: a computation, checked by the kernel) ---------- *)
Definition lsl_M (a : Z) : smem := [YP09.mkRegion None a (a + 4) a (a + 4) []].
Definition lsl_chk {fx : FPState} (pc a : Z) : bool :=
  let e := h_head pc (lsl_M a) in
  let '(s1, st) := run_stopsU false 8 nostop e in
  match st with
  | RS_stopped (SR_jalr t) => sv_eqb t (SOff 1 0) && keepr e s1 && is_ret (ss_pc s1) &&
      match val4_at (ss_mem s1) None a with Some v => sv_eqb v (SOff 10 0) | None => false end &&
      wrN (ss_mem s1) None a 4
  | _ => false
  end.
Lemma lsl_run_ok : forall fx : FPState, @lsl_chk fx AV_LOG_SET_LEVEL AV_LOG_LEVEL = true.
Proof. intros fx. vm_compute. reflexivity. Qed.

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Theorem av_log_set_level_ok : s_holds API (S_log_set_level AV_LOG_LEVEL) AV_LOG_SET_LEVEL.
Proof.
intros [fx L A regs mem md] lv Hpre0. unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, S_log_set_level, NativeWorld.FnPc.FnForm2.abi_pre, hs in Hpre0.
cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk sc_a sc_fp sc_pre h_L h_A h_mem h_md] in Hpre0.
destruct Hpre0 as ((Hfrm & Harg & Hcp) & _ & (Hp0 & Hp4 & Hur)).
pose proof (Harg 0%nat lv eq_refl ltac:(lia)) as Ha0. replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) in Ha0 by (apply bv_eq; reflexivity).
destruct Hcp as (HMR & _ & _ & Hret & _ & _ & _ & _ & _ & Herr & _).
set (lvl := AV_LOG_LEVEL) in *.
assert (Hlv : lvl = 0x1f1dc0) by reflexivity.
unfold NativeWorld.FnPc.FnForm.f_entry, NativeWorld.FnPc.FnForm.f_at. cbn [s_fx s_L s_A s_regs s_mem s_md].
pose proof (lsl_run_ok fx) as Hchk. unfold lsl_chk in Hchk. fold lvl in Hchk.
set (e := h_head AV_LOG_SET_LEVEL (lsl_M lvl)) in *.
destruct (run_stopsU false 8 nostop e) as [s1 st] eqn:Hrun.
destruct st as [| |why]; try discriminate Hchk. destruct why; try discriminate Hchk.
repeat rewrite andb_true_iff in Hchk. destruct Hchk as ((((Ht & Hkeep) & Hisret) & Hval) & Hw4).
destruct (val4_at (ss_mem s1) None lvl) as [v4|] eqn:Hv4; [|discriminate Hval]. apply sv_eqb_eq in Hval. subst v4.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs fp_regs xs).
set (ms := mkst regs (Z_to_bv 64 AV_LOG_SET_LEVEL) mem (seg_rom zsegs)).
assert (HM : mem_ok zsegs E mem (lsl_M lvl)).
{ apply mem_ok_one; [rewrite Hlv; reflexivity|]. unfold region_ok, lsl_M. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks base_val].
  split; [lia|]. split; [lia|].
  split; [intros o Ho; replace (0 + o) with (lvl + (o - lvl)) by lia; apply (proj1 (Hur (o - lvl) ltac:(lia))) | constructor]. }
pose proof (h_st_ok AV_LOG_SET_LEVEL (lsl_M lvl) xs regs mem Hfrm HM) as HS0. fold E e ms in HS0.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 8 nostop E _ s1 _ ms HS0 Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr).
cbv beta iota in HS1.
destruct (keepr_ok E e s1 ms ms1 Hkeep HS0 HS1) as (Hra1 & Hpres & Hfp & Hrv).
change (ms_regs ms) with regs in Hra1, Hpres. change (ms_fregs ms) with fp_regs in Hfp. change (ms_mem ms) with mem in Hfr.
change (ss_mem e) with (lsl_M lvl) in Hfr.
pose proof (ret_step E s1 ms1 HS1 Hrv Hisret ltac:(rewrite Hra1; exact Hret)) as Hms2.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh & Hlz & Hmat).
apply (SR_msteps zsegs ms _ md _ Hh Hlz (msteps_trans zsegs _ _ _ Hms Hms2)).
apply SR_ret.
pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & _).
set (m1 := ms_mem ms1) in *.
assert (Hfr1 : forall x : word, ~ (lvl <= bv_unsigned x < lvl + 4) -> m1 x = mem x).
{ intros x Hx. apply Hfr. intros (r & [<-|[]] & Hr). cbn [r_base r_wlo r_whi base_val] in Hr. lia. }
assert (Hwz : forall i, 0 <= i < 4 -> writable_at zsegs m1 (lvl + i)).
{ intros i Hi. pose proof (wrN_sound E m1 (ss_mem s1) None lvl 4 HM1 Hw4 i Hi) as Hw. cbn [base_val] in Hw.
  replace (0 + lvl + i) with (lvl + i) in Hw by lia. exact Hw. }
assert (EQ : forall a, 0 <= a < 2 ^ 64 -> ~ (lvl <= a < lvl + 4) ->
  mbyte zsegs m1 a = mbyte zsegs mem a /\ (writable_at zsegs mem a <-> writable_at zsegs m1 a)).
{ intros a Ha Hn. apply mem_eq_at. apply Hfr1. rewrite u64_id by exact Ha. exact Hn. }
assert (Wm : forall a, 0 <= a < 2 ^ 64 -> writable_at zsegs mem a -> writable_at zsegs m1 a).
{ intros a Ha Hw. destruct (NativeWorld.Exp.DrvFRel.rng_dec lvl (lvl + 4) a) as [Y|Y].
  - replace a with (lvl + (a - lvl)) by lia. apply Hwz. lia.
  - exact (proj1 (proj2 (EQ a Ha Y)) Hw). }
assert (HMR1 : MR L A m1 md).
{ apply (MR_after API AX L A mem m1 md (fun a => lvl <= a < lvl + 4) HMR).
  - intros a. lia.
  - exact Hfr1.
  - intros a Ha. replace a with (lvl + (a - lvl)) by lia. exact (proj2 (Hur (a - lvl) ltac:(lia))).
  - intros a Ha _. replace a with (lvl + (a - lvl)) by lia. apply Hwz. lia. }
exists (FS (fp_of ms1) L A (ms_regs ms1) m1 md). left.
split; [unfold NativeWorld.FnPc.FnForm.f_at; cbn [s_fx s_L s_A s_regs s_mem s_md]; rewrite Hra1; reflexivity|].
unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret, S_log_set_level, hs. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk sc_a sc_fp sc_ret].
split.
{ unfold NativeWorld.FnPc.FnForm.ret_std. cbn [s_fx s_L s_A s_regs s_mem s_md]. split; [split; [exact Hfrm1 | exact Hfp]|]. split; [exact Hpres | exact HMR1]. }
split.
{ intros x [Hx|Hx]; [lia|]. pose proof NativeWorld.Exp.PostK.errno_low as ELO. apply Wm; [lia|]. exact (Herr x Hx). }
exists (HS L A m1 md). split.
{ unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_mem h_md s_L s_A s_mem s_md]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. intros y0 _ _. split; [reflexivity | tauto]. }
split.
{ unfold NativeWorld.FnPc.FnForm2.hsame, rng. cbn [h_L h_A h_mem h_md]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. intros y0 Hy0 Hn. exact (EQ y0 Hy0 Hn). }
split.
{ intros i Hi. cbn [h_mem]. pose proof (val4_at_sound E m1 (ss_mem s1) None lvl (SOff 10 0) HM1 Hv4 i Hi) as Hb.
  cbn [base_val] in Hb. replace (0 + lvl + i) with (lvl + i) in Hb by lia. rewrite Hb. do 2 f_equal.
  rewrite denot_off0. unfold E. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity). exact Ha0. }
intros i Hi. cbn [h_mem]. exact (Hwz i Hi).
Qed.

(* ---------- the site adapter ---------- *)
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.
Definition lsl_site (lvl : Z) : nsite :=
  NS (fun ss gs k =>
        match sstore (ss_mem ss) None lvl SZ4 (sr_get (ss_regs ss) 10) with Some _ => true | None => false end &&
        wrN (ss_mem ss) None lvl 4 && wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) &&
        (0 <=? lvl) && (lvl + 4 <=? errno_addr B))
     (fun ss => match sstore (ss_mem ss) None lvl SZ4 (sr_get (ss_regs ss) 10) with Some rs1 => rs1 | None => ss_mem ss end)
     (fun _ => None).
Lemma lsl_site_ok : forall lvl PC, ns_ok API E0 mem0 md0 L0 A0 gb0 STK Z (S_log_set_level lvl) PC (lsl_site lvl).
Proof.
intros lvl PC E ss ms md L A gs k sp HI _ Hcpre _ _ Hns.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
unfold lsl_site, ns_chk, ns_mem, ns_res in *. repeat rewrite andb_true_iff in Hns.
destruct Hns as ((((Hsto & Hw4) & Hwr0) & Hl0) & Hle). apply Z.leb_le in Hl0. apply Z.leb_le in Hle.
destruct (sstore (ss_mem ss) None lvl SZ4 (sr_get (ss_regs ss) 10)) as [rs1|] eqn:Esto; [|discriminate Hsto]. clear Hsto.
pose proof (wr_checkb_mono _ _ (gbL_le E _ gs HG) _ _ _ Hwr0) as Hwr.
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
set (v := sr_get (ss_regs ss) 10) in *.
assert (Hv : sv_denot E v = getr regs 10%bv) by (unfold regs, v; rewrite (Hregs 10%bv); reflexivity).
pose proof NativeWorld.Exp.PostK.errno_low as ELO. pose proof alloc_ceiling_val as ACV.
destruct (sstore_sound zsegs E mem (ss_mem ss) None lvl SZ4 v rs1 HM Esto) as (_ & HMw). cbn [base_val] in HMw.
replace (0 + lvl) with lvl in HMw by lia.
set (bs := st_bytes (nbytes SZ4) (sv_denot E v)) in *.
assert (Hbl : length bs = 4%nat) by reflexivity.
set (mem1 := wbytes mem (Z_to_bv 64 lvl) bs) in *.
assert (Hskel : skeleton rs1 = skeleton (ss_mem ss)) by (exact (store_region_skeleton _ _ _ _ _ _ Esto)).
assert (INW : forall i, 0 <= i < 4 -> in_wrange E (ss_mem ss) (lvl + i)).
{ intros i Hi. pose proof (wrN_in E (ss_mem ss) None lvl 4 Hw4 i Hi) as X. cbn [base_val] in X.
  replace (0 + lvl + i) with (lvl + i) in X by lia. exact X. }
assert (OUT : forall x, 0 <= x < 2 ^ 64 -> ~ (lvl <= x < lvl + 4) -> vis_eq mem mem1 x).
{ intros x Hx Hn. apply mem_eq_at. unfold mem1. apply YN2e.wbytes_other; rewrite ?Hbl; lia. }
assert (W1 : forall x, in_wrange E (ss_mem ss) x -> writable_at zsegs mem1 x).
{ intros x Hx. apply (in_wrange_writable E mem1 rs1 x HMw). exact (in_wrange_skeleton E (ss_mem ss) rs1 x (eq_sym Hskel) Hx). }
exists (bv_unsigned (getr regs 10%bv)), mem1.
cbn [sc_stk sc_a sc_fp sc_pre sc_ret sc_exit S_log_set_level].
split.
{ intros i w Hn Hi. destruct i as [|i]; [|destruct i; discriminate Hn]. injection Hn as <-.
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) by (apply bv_eq; reflexivity). rewrite Z_to_bv_bv_unsigned. reflexivity. }
split.
{ intros x Hx [Hs|Hs]; unfold rng in Hx; lia. }
split.
{ split; [exact Hl0|]. split; [lia|]. intros i Hi. cbn [h_mem h_L h_A]. split.
  - pose proof (wrN_sound E mem (ss_mem ss) None lvl 4 HM Hw4 i Hi) as X. cbn [base_val] in X.
    replace (0 + lvl + i) with (lvl + i) in X by lia. exact X.
  - exact (wr_not_owned API AX E _ _ k L A mem md _ HH HMR HG HSA Hwr _ (INW i Hi)). }
split; [exact HMw|]. split; [exact (wdom_skel _ _ Hskel)|].
split.
{ intros x Hx Hnw. apply (OUT x Hx). intros Hin. apply Hnw. replace x with (lvl + (x - lvl)) by lia. apply INW. lia. }
split.
{ intros x Hx Hwm. destruct (YL01.in_wrange_dec E (ss_mem ss) x) as [Y|Y]; [exact (W1 x Y)|].
  assert (Hn : ~ (lvl <= x < lvl + 4)) by (intros Hin; apply Y; replace x with (lvl + (x - lvl)) by lia; apply INW; lia).
  exact (proj1 (proj2 (OUT x Hx Hn)) Hwm). }
split; [|intros h' xpc []].
intros h' r ((EL & EA & Emd & Hsame) & Hlow & Hwh). cbn [h_L h_A h_mem h_md] in EL, EA, Emd, Hsame.
split; [exact EL|]. split; [exact EA|]. split; [exact Emd|]. split; [|exact I].
intros x Hx _. destruct (NativeWorld.Exp.DrvFRel.rng_dec lvl (lvl + 4) x) as [Y|Y].
- unfold NativeWorld.FnPc.FnSiteG.vis_eq. split.
  + replace x with (lvl + (x - lvl)) at 1 by lia. rewrite (Hlow (x - lvl) ltac:(lia)).
    unfold mem1. rewrite (YN2e.wbytes_mbyte_in zsegs bs mem lvl x) by (rewrite ?Hbl; lia).
    unfold bs, st_bytes. cbn [nbytes]. rewrite nth_error_zbytes by lia.
    rewrite Z_to_bv_bv_unsigned, Hv. unfold byte_of_word. do 3 f_equal. lia.
  + split; intros _.
    * replace x with (lvl + (x - lvl)) by lia. apply Hwh. lia.
    * apply W1. replace x with (lvl + (x - lvl)) by lia. apply INW. lia.
- destruct (Hsame x Hx Y) as [P1 P2]. destruct (OUT x Hx Y) as [Q1 Q2]. unfold NativeWorld.FnPc.FnSiteG.vis_eq.
  rewrite P1, Q1. split; [reflexivity|]. rewrite <- Q2. exact P2.
Qed.
End c.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
