(* zero12v-pipe3 SCRATCH (B155 link 3; PLAYBOOK rule 9): ported from runs/aura2-walks2-root/theories/Harness/NativeExecution/DrvKLeaf.v by the installed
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
Require NativeWorld.Exp.DrvLRLeaf.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLRSoundW.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvPEntOk.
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
Local Notation HL := (@NativeWorld.Lib.Reusable.YN0l.HL native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Inv2 := (@NativeWorld.Exp.Drv2Sound.Inv2 native_image_ctx) (only parsing).
Local Notation InvL := (@NativeWorld.Exp.DrvLRSound.InvL native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation RelL := (@NativeWorld.Exp.DrvLRRel.RelL native_image_ctx) (only parsing).
Local Notation leaf_globals := (@NativeWorld.Exp.LeafPost.leaf_globals native_image_ctx) (only parsing).
Local Notation leaf_postL := (@NativeWorld.Exp.DrvLRLeaf.leaf_postL native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* DrvKLeaf: the return leaf of VNULL's <= 1024 harness under driveB's allocator invariant RK (DrvKSound / DrvKSoundW)
   instead of DrvLRSound's budget.  At a leafP leaf the ghost heap is empty, so the state is in RK hmax Lm Ub A 0:
   - its res_ok A (lib_delta n b) comes from RK by RESF (for net_shape BdA this is QoiNetStart.RIa_res; for anull_shape
     with b = bnd Ub hmax Lm sb it is resf_bnd below, Bal7a.struct_res and rb_iter's monotonicity);
   - RK hmax Lm Ub A' 0 itself is handed to the continuation, so that the net contract's allocator invariant RIa at the
     return (RIa = RK 8000 (2 ^ 28 + 8192) 2 _ 0) needs no further argument; the count |user_blocks A'| <= |user_blocks A0| (CNT
     with gs = []) is handed on as well.
   The proof is DrvLRLeaf.leaf_core / leafP_L / leafP_LW's, through DrvLRLeaf.leaf_postL. *)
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
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound DrvPEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW.
From NativeWorld.Exp Require Import DrvLRLeaf.
From Exp Require Import DrvBRes ResA.
From Exp Require Bal7a.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.

(* RESF for anull_shape at the bound RK gives *)
Lemma resf_bnd {fx : FPState} {rc : RunCeil} hmax Lm sb Ub n : 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) -> 0 <= Lm ->
  forall A, RK hmax Lm Ub A 0 -> res_ok A (@lib_delta anull_shape n (Bal7a.bnd Ub hmax Lm sb)).
Proof.
intros Hsb Hsbh HL A (HW & HE & HK & HSM & Hl). cbn [lib_delta anull_shape].
apply (res_ok_mono _ (rb_iter 0 (Bal7a.bnd Ub hmax Lm sb))); [apply rb_iter_le; lia|].
cbn [rb_iter]. apply Bal7a.struct_res; try assumption. lia.
Qed.

Section l. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Variables (hmax Lm : Z) (Ub : nat).

(* the continuation's acceptance condition: DrvLRTop.vnull_K_ok plus RK at the return *)
Definition vnull_K_okK L0 A0 regs0 mem0 md0 p n b (K : lleaf -> TSet) : Prop :=
  forall (l : lleaf) (c' : config),
  (exists (fx' : FPState) L' A' regs' mem' md',
    c' = mkCfg (@mkst fx' regs' (Z_to_bv 64 RA_LIB) mem' (seg_rom zsegs)) md' /\
    frm_zero (@fp_csr fx') /\
    lib_post_x (LS:=LS) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK L0 A0 regs0 mem0 md0 p n b l L' A' regs' mem' md' /\
    YO0d.word_mem zsegs mem' L_CADDR L_C /\ (forall i, 0 <= i < 4 -> mbyte zsegs mem' (L_LVL + i) = Some (Z_to_bv 8 0)) /\
    (length (user_blocks A') <= length (user_blocks A0))%nat /\ RK hmax Lm Ub A' 0) ->
  realizes zsegs c' (K l).

Section k.
Variables (L0 : layout) (A0 : astate) (regs0 : bvmap 5 word) (mem0 : word -> option byte) (md0 : Model).
Variables (p n : Z) (pl : list byte) (b : rbound) (E0 : env) (K : lleaf -> TSet).
Hypothesis HP : lib_pre_x (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b.
Hypothesis Hsp0 : bv_unsigned (ew E0 0) = spZ regs0.
Hypothesis Hreg0 : forall r, In r L_SAVED -> sv_denot E0 (nth (Z.to_nat r) l_regs0 (SLit 0)) = getr regs0 (Z_to_bv 5 r).
Hypothesis HW4 : forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q.
Hypothesis RESF : forall A, RK hmax Lm Ub A 0 -> res_ok A (lib_delta n b).
Hypothesis HK : vnull_K_okK L0 A0 regs0 mem0 md0 p n b K.

Lemma leaf_coreK : forall ss E ms md L A gb k, leaf3g k [] ss = true -> Inv2 API E ss ms md L A gb k ->
  RelL API E0 mem0 md0 L0 A0 [] LIB_STACK 1 E (ss_mem ss) (ms_mem ms) md L A gb k -> savok E0 E ->
  (length (user_blocks A) <= length (user_blocks A0))%nat -> RK hmax Lm Ub A 0 ->
  realizes zsegs (mkCfg ms md) (K (LL 0 (m_fs md0) [])).
Proof.
intros ss E ms md L A gb k Hlg HI HRel HSV HC HRK. unfold leaf3g in Hlg. apply andb_prop in Hlg as [Hl3 Hg].
destruct (leaf_postL API E0 L0 A0 regs0 mem0 md0 p n pl b E ss ms md L A gb k HP Hsp0 Hreg0 HW4 Hl3 HI HRel HSV (RESF A HRK))
  as (Hms & Hfz & Hpost).
destruct HI as ((HS & _) & _).
destruct (leaf_globals E ss ms HS Hg) as (G1 & G2).
apply HK. exists (fp_of ms), L, A, (ms_regs ms), (ms_mem ms), md.
split; [f_equal; exact Hms|]. split; [exact Hfz|]. split; [exact Hpost|]. split; [exact G1|]. split; [exact G2|].
split; [exact HC | exact HRK].
Qed.

Lemma leafP_K : forall k gs ss E ms md L A, leafP k gs ss = true ->
  InvL API E0 mem0 md0 L0 A0 [] LIB_STACK E ss ms md L A (gbx E gs) k -> RK hmax Lm Ub A (length gs) ->
  realizes zsegs (mkCfg ms md) (K (LL 0 (m_fs md0) [])).
Proof.
intros k gs ss E ms md L A H (((HI & Hid) & _) & HRel & HSV & _ & HCN) HRK.
pose proof HI as (HS & _). pose proof HS as (_ & _ & _ & _ & _ & _ & _ & _ & HG).
unfold leafP in H. apply orb_prop in H as [H|H]; [apply orb_prop in H as [H|H]|].
- apply andb_prop in H as [Hlg Hnil]. destruct gs as [|g gs]; [|discriminate Hnil].
  apply (leaf_coreK ss E ms md L A _ k Hlg (conj HI Hid) HRel HSV); [|exact HRK]. cbn [gbx map length] in HCN. lia.
- exfalso. exact (lin_unsat_sound E _ HG H).
- exfalso. exact (cond_refuted_sound E _ HG H).
Qed.

Lemma leafP_KW : forall k gs ss E ms md L A, leafP k gs ss = true ->
  InvLW API E0 mem0 md0 L0 A0 [] LIB_STACK E ss ms md L A (gbx E gs) k -> RK hmax Lm Ub A (length gs) ->
  realizes zsegs (mkCfg ms md) (K (LL 0 (m_fs md0) [])).
Proof.
intros k gs ss E ms md L A H ((HI & Hid) & HRel & HSV & _ & HCN) HRK.
pose proof HI as (HS & _). pose proof HS as (_ & _ & _ & _ & _ & _ & _ & _ & HG).
unfold leafP in H. apply orb_prop in H as [H|H]; [apply orb_prop in H as [H|H]|].
- apply andb_prop in H as [Hlg Hnil]. destruct gs as [|g gs]; [|discriminate Hnil].
  apply (leaf_coreK ss E ms md L A _ k Hlg (conj HI Hid) HRel HSV); [|exact HRK]. cbn [gbx map length] in HCN. lia.
- exfalso. exact (lin_unsat_sound E _ HG H).
- exfalso. exact (cond_refuted_sound E _ HG H).
Qed.
End k.
End l.
Print Assumptions resf_bnd.
Print Assumptions leafP_K.
Print Assumptions leafP_KW.

End NativeWorldImage.
