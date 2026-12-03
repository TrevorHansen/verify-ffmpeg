(* zero12v-pipe3 SCRATCH (B155 link 3; PLAYBOOK rule 9): ported from runs/aura2-walks2-root/theories/Harness/NativeExecution/VnLRLeaf.v by the installed
   retarget_decoder_next.py --add (tag Aura2=ZERO12V; literal decisions runs/zero12v-pipe3/port/a2-z12-decisions2.json) and
   runs/zero12v-pipe3/scripts/fix_names.py (AURA2 rule-table modules -> Codec.Rule.Z12Check / Z12Inst; a2_ -> z12_).  Run
   names 'zero12v-skel*', 'zero12v-walks*', 'zero12v-entry*' in the comments below are AURA2's runs (aura2-...), renamed by
   the tag pass; AURA2 job / certificate names in comments describe AURA2's data, not ZERO12V's. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlBig7.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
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
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Hctx := (@NativeWorld.Lib.Reusable.YN1s.Hctx native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation Inv2 := (@NativeWorld.Exp.Drv2Sound.Inv2 native_image_ctx) (only parsing).
Local Notation InvL := (@NativeWorld.Exp.DrvLRSound.InvL native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation RelL := (@NativeWorld.Exp.DrvLRRel.RelL native_image_ctx) (only parsing).
Local Notation X2 := (@NativeWorld.Lib.Reusable.YN1u.X2 native_image_ctx) (only parsing).
Local Notation blk_range := (@NativeWorld.Exp.LeafRel.blk_range native_image_ctx) (only parsing).
Local Notation errno_r := (@NativeWorld.Exp.LeafRel.errno_r native_image_ctx) (only parsing).
Local Notation errno_v := (@NativeWorld.Exp.LeafRel.errno_v native_image_ctx) (only parsing).
Local Notation leaf_globals := (@NativeWorld.Exp.LeafPost.leaf_globals native_image_ctx) (only parsing).
Local Notation pimemV_wr := (@NativeWorld.Exp.VnEntOk.pimemV_wr native_image_ctx) (only parsing).
Local Notation src0_sink_in_img := (@NativeWorld.Lib.Reusable.YI5c.src0_sink_in_img native_image_ctx) (only parsing).
Local Notation src0_syms_ok := (@NativeWorld.YH02.src0_syms_ok native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvLRLeaf.v (the ANULL run dir's tmp/t) for VNULL's kit, with the
   entry DrvPEnt.p_entryG V_RELRO (VnEnt, VnEntOk) in place of P_IMG_RELRO (DrvPEntOk) in rel_entryL. *)
(* DrvLRLeaf: the return leaf of VNULL's <= 1024 harness, for leafP (DrvPDefs) under the frame invariants of DrvLRSound
   (InvL, driveP) and DrvLRSoundW (InvLW, driveW), and the frame relation at the harness entry.
   - rel_entryL: RelL holds at p_entryG (the entry's write ranges are its LIB_STACK frame, hw4 and errno).
   - leaf_postL: LeafPost.leaf_post with RelL / savok in place of LeafRel.Rel: at a leaf3 state, with res_ok, the return
     configuration meets lib_post_x.
   - leafP_L / leafP_LW: a leafP leaf (leaf3g with gs = [], or a refuted state) realizes the contract continuation
     K (LL 0 fs []), given that K accepts lib_post_x plus the harness globals (c = L_C, av_log_level = 0) and the user
     block count |user_blocks A'| <= |user_blocks A| (gs = [] at the leaf). *)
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
From NativeWorld.Exp Require Import DrvPSound DrvPEnt VnEnt VnEntOk LeafEnt LeafDefs.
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
From NativeWorld.Exp Require Import DrvPSound DrvPEnt VnEnt VnEntOk LeafEnt LeafDefs.
From Stdlib Require Import ZArith NArith List Lia Bool Classical_Prop.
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
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound VnEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.

Lemma denot_savedL : forall E E0 r, savok E0 E -> In r L_SAVED ->
  sv_denot E (nth (Z.to_nat r) l_regs0 (SLit 0)) = sv_denot E0 (nth (Z.to_nat r) l_regs0 (SLit 0)).
Proof.
intros E E0 r HR Hin.
repeat (destruct Hin as [<-|Hin]; [
  match goal with |- context [nth (Z.to_nat ?r) ?l ?d] =>
    let v := eval vm_compute in (nth (Z.to_nat r) l d) in change (nth (Z.to_nat r) l d) with v end;
  cbn [sv_denot]; rewrite ?HR by reflexivity; reflexivity|]).
destruct Hin.
Qed.

Section l. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Lemma okb_nil : forall E0 L0 q, okbL E0 L0 [] q.
Proof. intros E0 L0 q (a0 & s0 & [] & _). Qed.

(* ---------- RelL at the harness entry ---------- *)
Lemma rel_entryL : forall L0 A0 regs0 mem0 md0 p n pl b lo hi c lvl E0,
lib_pre_x (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b ->
bv_unsigned (ew E0 0) = spZ regs0 ->
RelL API E0 mem0 md0 L0 A0 [] LIB_STACK 1 E0 (ss_mem (p_entryG V_RELRO lo hi c lvl)) mem0 md0 L0 A0 (gbx E0 []) NativeWorld.Exp.DrvGen.K0.
Proof.
intros L0 A0 regs0 mem0 md0 p n pl b lo hi c lvl E0 HP Hsp0.
pose proof HP as HP'. destruct HP' as [HP0 _].
destruct HP0 as [HM [HW [HB [Hid [Hra [Hal [Hsp [HspHi [HWstack [Htp [HWerrno [Hptr [Hsize [Hlive Hro]]]]]]]]]]]]]].
pose proof alloc_ceiling_val as ACV. pose proof ceil_v as CV. pose proof errno_v as EV.
split; [exact HM|]. split; [unfold LIB_STACK; lia|]. split; [rewrite Hsp0; exact Hsp|]. split; [unfold NativeWorld.Exp.DrvGen.K0; lia|].
split; [apply env_agree_refl|]. split; [exists (m_vmmaps md0); apply with_vmmaps_self|].
split; [intros q sz Hq _; split; [exact Hq | reflexivity]|].
split; [intros a s []|]. split; [intros a _; split; [reflexivity | tauto]|].
split; [intros a _; reflexivity|].
split.
{ intros a [Ha|Ha]; [apply HWstack; rewrite <- Hsp0; exact Ha | apply HWerrno; exact Ha]. }
intros a Ha. rewrite p_entryV_eq in Ha. cbn [ss_mem] in Ha. apply in_wrange_cons in Ha as [Ha|Ha].
- cbn [l_stack r_base r_wlo r_whi base_val] in Ha. split.
  + intros [(_ & X)|(X & _)]; [apply X; unfold LIB_STACK in *; lia|].
    pose proof (so_img_hi _ src0_syms_ok a X). rewrite Hsp0 in Ha. unfold LIB_STACK in *. lia.
  + intros (q & sz & Hq & _ & Hqa).
    destruct (blk_range API AX L0 A0 mem0 md0 a HM (ex_intro _ q (ex_intro _ sz (conj Hq Hqa)))) as (X1 & _).
    rewrite Hsp0 in Ha. unfold LIB_STACK in *. lia.
- assert (Himg : in_img B a) by (destruct (pimemV_wr E0 c lvl a Ha) as [X|X]; apply src0_sink_in_img; unfold hw4, NativeWorld.Exp.LeafRel.errno_r in X; rewrite ?EV in X; lia).
  split.
  + intros [(X & _)|(_ & _ & _ & X)].
    * pose proof (so_img_hi _ src0_syms_ok a Himg). lia.
    * apply X. destruct (pimemV_wr E0 c lvl a Ha) as [Y|Y]; [left; exact Y | right; left; exact Y].
  + intros (q & sz & Hq & _ & Hqa).
    destruct (blk_range API AX L0 A0 mem0 md0 a HM (ex_intro _ q (ex_intro _ sz (conj Hq Hqa)))) as (_ & X2). exact (X2 Himg).
Qed.

(* ---------- the leaf: lib_post_x from Inv2, RelL and savok at a leaf3 state ---------- *)
Theorem leaf_postL : forall (E0 : env) L0 A0 regs0 mem0 md0 p n pl b E ss ms md L A gb k,
lib_pre_x (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b ->
bv_unsigned (ew E0 0) = spZ regs0 ->
(forall r, In r L_SAVED -> sv_denot E0 (nth (Z.to_nat r) l_regs0 (SLit 0)) = getr regs0 (Z_to_bv 5 r)) ->
(forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
leaf3 k [] ss = true -> Inv2 API E ss ms md L A gb k ->
RelL API E0 mem0 md0 L0 A0 [] LIB_STACK 1 E (ss_mem ss) (ms_mem ms) md L A gb k -> savok E0 E ->
res_ok A (lib_delta n b) ->
ms = @mkst (fp_of ms) (ms_regs ms) (Z_to_bv 64 RA_LIB) (ms_mem ms) (seg_rom zsegs) /\ frm_zero (@fp_csr (fp_of ms)) /\
lib_post_x (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK L0 A0 regs0 mem0 md0 p n b (LL 0 (m_fs md0) [])
  L A (ms_regs ms) (ms_mem ms) md.
Proof.
intros E0 L0 A0 regs0 mem0 md0 p n pl b E ss ms md L A gb k HP Hsp Hreg0 HW4 Hlf
  ((HS & HSA & HMR & HW & HB & HH) & Hid) (HM0 & HST & Hsp0 & Hk & HE & HMD & HEB & HGB & HPm & HBm & HSc & HWR) HSV Hres.
destruct HP as [HP [Hlen [HD [Hres0 [Hroom [HSink [Hfd [Hsorted Hsp47]]]]]]]].
destruct HP as [_ [_ [_ [_ [Hra [Hal [Hspc [HspHi [HWstack [Htp [HWerrno [Hptr [Hsize [Hlive Hro]]]]]]]]]]]]]].
unfold leaf3 in Hlf. apply andb_prop in Hlf as [Hlf Hsv]. apply andb_prop in Hlf as [Hlf Hrv]. apply andb_prop in Hlf as [Hpc Ha0].
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Ha0.
assert (Hrv' : ss_resv ss = None) by (destruct (ss_resv ss); [discriminate | reflexivity]).
split; [rewrite <- Hpc; exact (st_okF_mkst zsegs E ss ms HS Hrv')|].
split; [exact (st_okF_frm zsegs E ss ms HS)|].
pose proof (st_okF_regs_ok zsegs E ss ms HS) as Hregs.
assert (LS0 : forall a, lib_scratch B LIB_STACK regs0 a <-> (bv_unsigned (ew E0 0) - LIB_STACK <= a < bv_unsigned (ew E0 0)) \/ errno_r a)
  by (intros a; unfold lib_scratch, NativeWorld.Exp.LeafRel.errno_r; rewrite Hsp; tauto).
assert (OKB := okb_nil E0 L0).
unfold lib_post_x. cbn [ll_ret ll_fs ll_out].
split; [exact HMR|]. split; [exact HW|]. split; [exact HB|]. split; [exact Hid|].
split; [rewrite (Hregs 10%bv); change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10); rewrite Ha0; reflexivity|].
split.
{ intros r Hr. assert (Hin : In r L_SAVED) by (unfold callee_saved in Hr; cbn; lia).
  rewrite (Hregs (Z_to_bv 5 r)). apply forallb_forall with (x := r) in Hsv; [| exact Hin]. apply sv_eqb_eq in Hsv.
  rewrite Hsv, (denot_savedL E E0 r HSV Hin). exact (Hreg0 r Hin). }
split.
{ destruct HMD as (vm & ->). exists vm, (m_fds md0), (m_statpins md0). split; [apply with_vmmaps_os_upd|]. reflexivity. }
split.
{ intros q sz Hin. exists q. exact (HEB q sz Hin (OKB q)). }
split.
{ intros a Ha Hn. apply HPm. left. split; [exact Ha|]. intros X. apply Hn. apply LS0. left. exact X. }
split.
{ intros a Himg Hst Hctx Herr Hhw. apply HPm. right. split; [exact Himg|]. split; [exact Hst|]. split; [exact Hctx|].
  intros [X|[X|(a0 & s0 & [] & _)]].
  - destruct (HW4 a X) as (q & Hq & Haq). exact (Hhw q Hq Haq).
  - exact (Herr X). }
split.
{ intros q sz i Hin _ Hi. apply HBm. exists q, sz. split; [exact Hin|]. split; [exact (OKB q) | lia]. }
split.
{ intros a Ha. apply HSc. apply LS0. exact Ha. }
split; [reflexivity|]. split; [reflexivity|]. split; [exact Hsorted|].
split.
{ assert (Hs1 : sink_none (SH:=src0_sink_head) (SK:=src0_sink) B (ms_mem ms) md0).
  { eapply sink_none_frame; [| exact HSink]. intros a Ha.
    destruct (skl_env B a Ha) as (H1 & H2 & H3 & H4).
    apply HPm. right. split; [exact H1|]. split; [exact H2|]. split; [exact H3|].
    intros [X|[X|(a0 & s0 & [] & _)]].
    - exact (env_not_hw4 a Ha eq_refl eq_refl X).
    - exact (H4 X). }
  destruct HMD as (vm & ->). destruct Hs1 as (X1 & X2 & X3). split; [exact X1|]. split; [exact X2|].
  rewrite with_vmmaps_fds. exact X3. }
split; [exact Hres|].
intros i Hi. destruct Hlive as [[-> _]|[_ (q & Hq & Hqa)]]; [lia|].
rewrite <- Hqa. apply HBm. exists q, n. split; [exact Hq|]. split; [exact (OKB q) | lia].
Qed.

(* ---------- leafP: the return, or a refuted state ---------- *)
Section k.
Variables (L0 : layout) (A0 : astate) (regs0 : bvmap 5 word) (mem0 : word -> option byte) (md0 : Model).
Variables (p n : Z) (pl : list byte) (b : rbound) (E0 : env) (K : lleaf -> TSet).
Hypothesis HP : lib_pre_x (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b.
Hypothesis Hsp0 : bv_unsigned (ew E0 0) = spZ regs0.
Hypothesis Hreg0 : forall r, In r L_SAVED -> sv_denot E0 (nth (Z.to_nat r) l_regs0 (SLit 0)) = getr regs0 (Z_to_bv 5 r).
Hypothesis HW4 : forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q.
Hypothesis HK : forall (l : lleaf) (c' : config),
  (exists (fx' : FPState) L' A' regs' mem' md',
    c' = mkCfg (@mkst fx' regs' (Z_to_bv 64 RA_LIB) mem' (seg_rom zsegs)) md' /\
    frm_zero (@fp_csr fx') /\
    lib_post_x (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK L0 A0 regs0 mem0 md0 p n b l L' A' regs' mem' md' /\
    YO0d.word_mem zsegs mem' L_CADDR L_C /\ (forall i, 0 <= i < 4 -> mbyte zsegs mem' (L_LVL + i) = Some (Z_to_bv 8 0)) /\
    (length (user_blocks A') <= length (user_blocks A0))%nat) ->
  realizes zsegs c' (K l).

Lemma leaf_core : forall ss E ms md L A gb k, leaf3g k [] ss = true -> Inv2 API E ss ms md L A gb k ->
  RelL API E0 mem0 md0 L0 A0 [] LIB_STACK 1 E (ss_mem ss) (ms_mem ms) md L A gb k -> savok E0 E ->
  (length (user_blocks A) <= length (user_blocks A0))%nat -> res_ok A (lib_delta n b) ->
  realizes zsegs (mkCfg ms md) (K (LL 0 (m_fs md0) [])).
Proof.
intros ss E ms md L A gb k Hlg HI HRel HSV HC Hres. unfold leaf3g in Hlg. apply andb_prop in Hlg as [Hl3 Hg].
destruct (leaf_postL E0 L0 A0 regs0 mem0 md0 p n pl b E ss ms md L A gb k HP Hsp0 Hreg0 HW4 Hl3 HI HRel HSV Hres)
  as (Hms & Hfz & Hpost).
destruct HI as ((HS & _) & _).
destruct (leaf_globals E ss ms HS Hg) as (G1 & G2).
apply HK. exists (fp_of ms), L, A, (ms_regs ms), (ms_mem ms), md.
split; [f_equal; exact Hms|]. split; [exact Hfz|]. split; [exact Hpost|]. split; [exact G1|]. split; [exact G2 | exact HC].
Qed.

Lemma leafP_L : forall k gs ss E ms md L A, leafP k gs ss = true ->
  InvL API E0 mem0 md0 L0 A0 [] LIB_STACK E ss ms md L A (gbx E gs) k -> res_ok A (lib_delta n b) ->
  realizes zsegs (mkCfg ms md) (K (LL 0 (m_fs md0) [])).
Proof.
intros k gs ss E ms md L A H (((HI & Hid) & _) & HRel & HSV & _ & HCN) Hres.
pose proof HI as (HS & _). pose proof HS as (_ & _ & _ & _ & _ & _ & _ & _ & HG).
unfold leafP in H. apply orb_prop in H as [H|H]; [apply orb_prop in H as [H|H]|].
- apply andb_prop in H as [Hlg Hnil]. destruct gs as [|g gs]; [|discriminate Hnil].
  apply (leaf_core ss E ms md L A _ k Hlg (conj HI Hid) HRel HSV); [|exact Hres]. cbn [gbx map length] in HCN. lia.
- exfalso. exact (lin_unsat_sound E _ HG H).
- exfalso. exact (cond_refuted_sound E _ HG H).
Qed.

Lemma leafP_LW : forall k gs ss E ms md L A, leafP k gs ss = true ->
  InvLW API E0 mem0 md0 L0 A0 [] LIB_STACK E ss ms md L A (gbx E gs) k -> res_ok A (lib_delta n b) ->
  realizes zsegs (mkCfg ms md) (K (LL 0 (m_fs md0) [])).
Proof.
intros k gs ss E ms md L A H ((HI & Hid) & HRel & HSV & _ & HCN) Hres.
pose proof HI as (HS & _). pose proof HS as (_ & _ & _ & _ & _ & _ & _ & _ & HG).
unfold leafP in H. apply orb_prop in H as [H|H]; [apply orb_prop in H as [H|H]|].
- apply andb_prop in H as [Hlg Hnil]. destruct gs as [|g gs]; [|discriminate Hnil].
  apply (leaf_core ss E ms md L A _ k Hlg (conj HI Hid) HRel HSV); [|exact Hres]. cbn [gbx map length] in HCN. lia.
- exfalso. exact (lin_unsat_sound E _ HG H).
- exfalso. exact (cond_refuted_sound E _ HG H).
Qed.
End k.
End l.
Print Assumptions rel_entryL.
Print Assumptions leaf_postL.
Print Assumptions leafP_L.
Print Assumptions leafP_LW.

End NativeWorldImage.
