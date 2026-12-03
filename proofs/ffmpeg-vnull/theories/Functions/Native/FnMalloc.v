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
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnMallocz.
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
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation G12 := (@NativeWorld.Exp.ReaY01.G12 native_image_ctx) (only parsing).
Local Notation G8 := (@NativeWorld.Exp.ReaY01.G8 native_image_ctx) (only parsing).
Local Notation HL := (@NativeWorld.Lib.Reusable.YN0l.HL native_image_ctx) (only parsing).
Local Notation HS0 := (@NativeWorld.Lib.Reusable.YN08.HS0 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW2 := (@NativeWorld.Lib.Reusable.YN08.HW2 native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation M5 := (@NativeWorld.Exp.ReaY02.M5 native_image_ctx) (only parsing).
Local Notation MR_after := (@NativeWorld.FnPc.FnChl.MR_after native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation errno_v := (@NativeWorld.Exp.LeafRel.errno_v native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation fld8 := (@NativeWorld.FnPc.FnForm.fld8 native_image_ctx) (only parsing).
Local Notation h8 := (@NativeWorld.FnPc.FnForm2.h8 native_image_ctx) (only parsing).
Local Notation h_st_ok := (@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation keepL_ok := (@NativeWorld.FnPc.FnMallocz.keepL_ok native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation mem_ok_one := (@NativeWorld.FnPc.FnBase.mem_ok_one native_image_ctx) (only parsing).
Local Notation mz_pre := (@NativeWorld.FnPc.FnMallocz.mz_pre native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
Local Notation ret_step := (@NativeWorld.FnPc.FnChl.ret_step native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation run_stopsU_sound := (@NativeWorld.Exp.DrvWSound.run_stopsU_sound native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation src0_img_range := (@NativeWorld.Lib.Reusable.YN0i.src0_img_range native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation wrN_sound := (@NativeWorld.FnPc.FnChl.wrN_sound native_image_ctx) (only parsing).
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
From NativeWorld.Exp Require ReaW0b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
From NativeWorld.Exp Require Import AlBig4 PmGlue AlPre PmPre.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep FnChl FnForm FnForm2 FnMallocz.
Import ListNotations.
Open Scope Z_scope.
Ltac Zify.zify_convert_to_euclidean_division_equations_flag ::= constr:(true).
(* FnMalloc (2026-11-13, site-alloc job): av_malloc's summary contract and its proof against the code of the pinned
   VNULL binary (av_malloc at 0x81c3c; libavutil/mem.c).  A SECOND instance of the class-A rule, with the block's
   contents unspecified (as_zero = false).  Same precondition as av_mallocz (FnMallocz.mz_pre: literal-free size
   0 < n < 2^62, n <= max_alloc_size, __malloc_replaced = 0, allocator initialised, the grant); return: one new block
   (q, n), its address in a0, hframe with empty footprint and exempt set.  Stack: av_malloc's 48-byte frame plus
   posix_memalign's.  Proof: two generated runs (entry -> posix_memalign; its return point -> ret), posix_memalign by
   the kit's realization PMRA. *)
Definition AV_MALLOC : Z := 0x81c3c.
Definition ML_RET1 : Z := 0x81c7c.
Definition ML_STK : Z := 48 + PM_STACK.
Section ct. Context {rc : RunCeil}.
Definition ml_ret (h : hstate) (n : Z) (h' : hstate) (r : Z) : Prop :=
  exists q, hframe (fun _ => False) (fun _ => False) h h' /\ heap_steps [HAlloc q n] (h_A h) (h_A h') /\
    r = ptr_addr (h_L h') q.
Definition S_av_malloc : scontract Z := SC ML_STK (fun n => [n]) (fun _ _ _ => False) mz_pre ml_ret s_noexit.
End ct.
Definition mlB : smem := [YP09.mkRegion (Some 2%nat) 0 48 0 0
  [mkChunk 8 (CVal 8 (SOff 200 0)); mkChunk 24 (CVal 8 (SOff 201 0)); mkChunk 32 (CVal 8 (SOff 202 0)); mkChunk 40 (CVal 8 (SOff 203 0))]].
Definition mlA_chk {fx : FPState} : bool :=
  let e := h_head AV_MALLOC mzA in
  let '(s1, st) := run_stopsU false 64 (fun s => ss_pc s =? PM_ENTRY) (add_cond (add_cond e cA1) cA2) in
  match st with
  | RS_running => (ss_pc s1 =? PM_ENTRY) && keepL csM2 e s1 &&
      sv_eqb (rg s1 1) (SLit ML_RET1) && sv_eqb (rg s1 2) (SOff 2 (-48)) && sv_eqb (rg s1 8) (SOff 10 0) &&
      sv_eqb (rg s1 10) (SOff 2 (-40)) && sv_eqb (rg s1 11) (SLit 16) && sv_eqb (rg s1 12) (SOff 10 0) &&
      svw s1 (Some 2%nat) (-8) (SOff 1 0) && svw s1 (Some 2%nat) (-16) (SOff 8 0) &&
      svw s1 (Some 2%nat) (-24) (SOff 9 0) &&
      wrN (ss_mem s1) (Some 2%nat) (-48) 48 && bv_eqb (v_jalr (Z_to_bv 64 ML_RET1) 0) (Z_to_bv 64 ML_RET1)
  | _ => false
  end.
Definition mlB_chk {fx : FPState} : bool :=
  let e := h_head ML_RET1 mlB in
  let '(s1, st) := run_stopsU false 64 nostop (add_cond (add_cond e cB1) cB2) in
  match st with
  | RS_stopped (SR_jalr t) => sv_eqb t (SOff 203 0) && keepL csM2 e s1 && is_ret (ss_pc s1) &&
      sv_eqb (rg s1 1) (SOff 203 0) && sv_eqb (rg s1 2) (SOff 2 48) && sv_eqb (rg s1 8) (SOff 202 0) &&
      sv_eqb (rg s1 9) (SOff 201 0) && sv_eqb (rg s1 10) (SOff 200 0)
  | _ => false
  end.
Lemma ml_runs_ok : forall fx : FPState, @mlA_chk fx = true /\ @mlB_chk fx = true.
Proof. intros fx. vm_compute. split; reflexivity. Qed.

Section p. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.

Theorem av_malloc_ok : s_holds API S_av_malloc AV_MALLOC.
Proof.
intros [fx L A regs mem md] n Hpre0.
unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnForm2.abi_pre, S_av_malloc, hs in Hpre0.
cbn [sc_stk sc_a sc_fp sc_pre s_fx s_L s_A s_regs s_mem s_md h_L h_A h_mem h_md NativeWorld.FnPc.FnMallocz.mz_pre] in Hpre0.
destruct Hpre0 as ((Hfrm & Harg & Hcpk) & _ & (Hn & (v & Hv64 & Hv & Hvn) & Hrepl & Hid & Hok)).
assert (Ha0 : getr regs 10%bv = Z_to_bv 64 n).
{ pose proof (Harg 0%nat n eq_refl ltac:(lia)) as H.
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) in H by (apply bv_eq; reflexivity). exact H. }
pose proof Hcpk as (HMR & HW & HB & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & _).
unfold NativeWorld.FnPc.FnForm.f_entry, NativeWorld.FnPc.FnForm.f_at. cbn [s_fx s_L s_A s_regs s_mem s_md].
destruct (ml_runs_ok fx) as (HA & _).
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
assert (STKv : ML_STK = 48 + 8240) by reflexivity.
pose proof (u64_range (getr regs 2%bv)) as Hsp64. fold (spZ regs) in Hsp64.
set (sp := spZ regs) in *.
set (xs := fun i : nat => match i with O => Z_to_bv 64 v | _ => Z_to_bv 64 0 end).
set (E := h_env regs fp_regs xs).
set (e := h_head AV_MALLOC mzA).
set (ms := mkst regs (Z_to_bv 64 AV_MALLOC) mem (seg_rom zsegs)).
assert (Hb2 : base_val E (Some 2%nat) = sp).
{ cbn [base_val]. unfold E. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). reflexivity. }
assert (Hx0 : sv_denot E (SOff 200 0) = Z_to_bv 64 v) by (rewrite denot_off0; exact (h_ew_x regs fp_regs xs 0)).
assert (Er : forall r : nat, (r < 32)%nat -> sv_denot E (SOff r 0) = getr regs (Z_to_bv 5 (Z.of_nat r))).
{ intros r Hr. rewrite denot_off0. unfold E. rewrite h_ew_r by exact Hr. reflexivity. }
assert (E10 : sv_denot E (SOff 10 0) = Z_to_bv 64 n).
{ rewrite (Er 10%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity). exact Ha0. }
assert (HM : mem_ok zsegs E mem mzA).
{ split; [reflexivity|]. split.
  - constructor; [|constructor; [|constructor]].
    + unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite Hb2.
      split; [lia|]. split; [lia|]. split; [intros o Ho; apply Hstk; lia | constructor].
    + unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks base_val]. unfold MAXA.
      split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
      constructor; [|constructor].
      intros i Hi0. assert (Hi : 0 <= i < 8) by exact Hi0. clear Hi0. cbn [c_off c_val].
      exists (byte_of_word (Z_to_bv 64 v) i). split; [cbn [cbyte]; rewrite Hx0; reflexivity|].
      unfold NativeWorld.FnPc.FnForm2.h8, NativeWorld.FnPc.FnForm.fld8 in Hv. cbn [h_mem] in Hv. rewrite <- (u64_id v Hv64) in Hv.
      replace (0 + 0x1f1dc8 + i) with (MAXA + Z.of_nat (Z.to_nat i)) by (unfold MAXA; lia).
      assert (Hk8 : (Z.to_nat i < 8)%nat) by lia.
      pose proof (Hv (Z.to_nat i) Hk8) as Hvi. rewrite Hvi. f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
  - cbn [pairwise_disjoint all_disjoint mzA]. split; [split; [|exact I]|split; exact I].
    unfold extent_disjoint. cbn [r_base r_lo r_hi]. rewrite Hb2. cbn [base_val]. unfold MAXA. lia. }
pose proof (h_st_ok AV_MALLOC mzA xs regs mem Hfrm HM) as HS0. fold E e ms in HS0.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh & Hlz & Hmat).
assert (HSA : st_okF zsegs E (add_cond (add_cond e cA1) cA2) ms).
{ apply st_okF_add_cond; [apply st_okF_add_cond; [exact HS0|]|].
  - rewrite Hx0, E10. cbn [branch_taken]. unfold bv_ltu. rewrite !u64_id by lia. apply negb_true_iff, Z.ltb_ge. lia.
  - rewrite E10. cbn [branch_taken]. change (sv_denot E (SLit 0)) with (Z_to_bv 64 0).
    destruct (bv_eqb (Z_to_bv 64 n) (Z_to_bv 64 0)) eqn:Heq; [|reflexivity].
    apply bv_eqb_eq in Heq. apply (f_equal bv_unsigned) in Heq. rewrite !u64_id in Heq by lia. clear -Heq Hn; lia. }
(* ---------- run A: entry -> posix_memalign ---------- *)
unfold mlA_chk in HA. fold e in HA.
destruct (run_stopsU false 64 (fun s => ss_pc s =? PM_ENTRY) (add_cond (add_cond e cA1) cA2)) as [s1 st] eqn:Hrun.
destruct st; try discriminate HA.
repeat rewrite andb_true_iff in HA.
destruct HA as ((((((((((((Hpc & Hkeep) & R1) & R2) & R8) & R10) & R11) & R12) & W8) & W16) & W24) & Hw48) & Hjr).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in R1. apply sv_eqb_eq in R2. apply sv_eqb_eq in R8. apply sv_eqb_eq in R10.
apply sv_eqb_eq in R11. apply sv_eqb_eq in R12.
unfold svw in W8, W16, W24.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-8)) as [w|] eqn:Hsv8; [|discriminate W8]. apply sv_eqb_eq in W8. subst w.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-16)) as [w|] eqn:Hsv16; [|discriminate W16]. apply sv_eqb_eq in W16. subst w.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-24)) as [w|] eqn:Hsv24; [|discriminate W24]. apply sv_eqb_eq in W24. subst w.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 64 _ E _ s1 _ ms HSA Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr).
cbv beta iota in HS1.
destruct (keepL_ok csM2 E e s1 ms ms1 Hkeep HS0 HS1) as (Hcs1 & Hfp1 & Hrv).
change (ms_regs ms) with regs in Hcs1. change (ms_fregs ms) with fp_regs in Hfp1.
change (ms_mem ms) with mem in Hfr. change (ss_mem (add_cond (add_cond e cA1) cA2)) with mzA in Hfr.
pose proof (st_okF_mkst zsegs E s1 ms1 HS1 Hrv) as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_regs_ok zsegs E s1 ms1 HS1) as RB.
pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & _).
set (regs1 := ms_regs ms1) in *. set (mem1 := ms_mem ms1) in *.
assert (RG : forall r, getr regs1 (Z_to_bv 5 r) = sv_denot E (rg s1 r)) by (intros r; unfold rg; apply RB).
assert (G1 : getr regs1 1%bv = Z_to_bv 64 ML_RET1) by (refine (eq_trans (RG 1) _); rewrite R1; reflexivity).
assert (G2 : getr regs1 2%bv = Z_to_bv 64 (sp - 48)).
{ refine (eq_trans (RG 2) _). rewrite R2. cbn [sv_denot]. change (bv_unsigned (ew E 2)) with (base_val E (Some 2%nat)). rewrite Hb2. reflexivity. }
assert (G8 : getr regs1 8%bv = Z_to_bv 64 n) by (refine (eq_trans (RG 8) _); rewrite R8; exact E10).
assert (G10 : getr regs1 10%bv = Z_to_bv 64 (sp - 40)).
{ refine (eq_trans (RG 10) _). rewrite R10. cbn [sv_denot]. change (bv_unsigned (ew E 2)) with (base_val E (Some 2%nat)). rewrite Hb2. reflexivity. }
assert (G11 : getr regs1 11%bv = Z_to_bv 64 16) by (refine (eq_trans (RG 11) _); rewrite R11; reflexivity).
assert (G12 : getr regs1 12%bv = Z_to_bv 64 n) by (refine (eq_trans (RG 12) _); rewrite R12; exact E10).
assert (Hsp1 : spZ regs1 = sp - 48) by (unfold spZ; rewrite G2; apply u64_id; lia).
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv8) as Fra. rewrite Hb2, (Er 1%nat ltac:(lia)) in Fra.
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv16) as Fs0. rewrite Hb2, (Er 8%nat ltac:(lia)) in Fs0.
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv24) as Fs1. rewrite Hb2, (Er 9%nat ltac:(lia)) in Fs1.
pose proof (wrN_sound E mem1 (ss_mem s1) (Some 2%nat) (-48) 48 HM1 Hw48) as Hw1. rewrite Hb2 in Hw1.
assert (HFR1 : forall y : word, ~ (sp - 48 <= bv_unsigned y < sp) -> mem1 y = mem y).
{ intros y Hy. apply Hfr. intros (r & Hin & Hr).
  destruct Hin as [<-|[<-|[]]]; cbn [r_base r_wlo r_whi] in Hr; rewrite ?Hb2 in Hr; cbn [base_val] in Hr; unfold MAXA in Hr; clear -Hy Hr; lia. }
assert (HFR1z : forall a, 0 <= a < 2 ^ 64 -> ~ (sp - 48 <= a < sp) ->
  mbyte zsegs mem1 a = mbyte zsegs mem a /\ (writable_at zsegs mem a <-> writable_at zsegs mem1 a)).
{ intros a Ha Hna. apply mem_eq_at. apply HFR1. rewrite u64_id by lia. exact Hna. }
assert (HMR1 : MR L A mem1 md).
{ apply (MR_after API AX L A mem mem1 md (fun a => sp - 48 <= a < sp) HMR).
  - intros a. lia.
  - exact HFR1.
  - intros a Ha Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho) as Hlo. clear -Ha Hlo Hceil STKv ACV. lia.
  - intros a Ha Hlow. clear -Ha Hlow Hceil STKv ACV. lia. }
assert (Hcs1' : forall r, In r csM2 -> getr regs1 (Z_to_bv 5 r) = getr regs (Z_to_bv 5 r)) by exact Hcs1.
assert (G4 : getr regs1 4%bv = getr regs 4%bv) by exact (Hcs1' 4 ltac:(cbn; tauto)).
assert (Hpre1 : call_pre_k B MR PM_STACK L A regs1 mem1 md).
{ unfold call_pre_k. split; [exact HMR1|]. split; [exact HW|]. split; [exact HB|].
  split; [rewrite G1; unfold LinuxProcessSemantics.Common.Hoare.ret_ok; apply bv_eqb_eq; exact Hjr|].
  rewrite Hsp1. split; [lia|]. split; [unfold PM_STACK, CALLOC_STACK, ALLOC_STACK; lia|]. split; [lia|].
  split; [intros a Ha; unfold PM_STACK, CALLOC_STACK, ALLOC_STACK in Ha; apply (proj2 (HFR1z a ltac:(lia) ltac:(lia))); apply Hstk; lia|].
  split; [rewrite G4; exact Htp|].
  split; [intros a Ha; apply (proj2 (HFR1z a ltac:(lia) ltac:(lia))); apply Herr; exact Ha|].
  intros Hf. cbn [h_A] in Hid. rewrite Hid in Hf. discriminate. }
assert (Hwres : forall i, 0 <= i < 8 -> writable_at (ms_segs B) mem1 (sp - 40 + i)).
{ intros i Hi. change (ms_segs B) with zsegs. replace (sp - 40 + i) with (sp + -48 + (8 + i)) by lia. apply Hw1. lia. }
assert (Hrepl1 : forall i, 0 <= i < 4 -> mbyte (ms_segs B) mem1 (REPL + i) = Some (Z_to_bv 8 0)).
{ intros i Hi. change (ms_segs B) with zsegs. rewrite (proj1 (HFR1z (REPL + i) ltac:(unfold REPL; lia) ltac:(unfold REPL; lia))). exact (Hrepl i Hi). }
apply (SR_msteps zsegs ms ms1 md _ Hh Hlz Hms). rewrite Hshape. fold regs1 mem1.
change (seg_rom zsegs) with (seg_rom (ms_segs B)).
eapply SR_bind.
{ apply (mreal_SR04 zsegs _ _ _ (PMRA (fp_of ms1) L A regs1 mem1 md n (sp - 40) Hpre1 G10 G11 G12 ltac:(lia) ltac:(lia) ltac:(lia) Hwres Hrepl1)).
  - apply malloc_safe; [exact HW | lia].
  - exact Hok. }
intros c' (r & tr & Hpath & HL).
destruct r as [[q|] A'].
2:{ exfalso. assert (Hov : size_overflows n = false) by (unfold size_overflows; apply Z.leb_gt; lia).
    destruct (malloc_cpath04_some n A tr (None, A') Hov Hpath) as (p & Hp). discriminate Hp. }
destruct HL as (L2 & regs2 & mem2 & md2 & -> & Hpost & Hres). cbn [fst snd] in Hres.
destruct Hres as (Ha02 & Hnz & (bq1 & bq2 & Hbq1 & Hbq2) & _ & Hslot & Hslotw).
rewrite G1. change (seg_rom (ms_segs B)) with (seg_rom zsegs).
pose proof Hpost as (HMR2 & HW2 & HB2 & Hly2 & Hstab2 & Hpres2 & Hvm2 & Hfr2 & Hbk2 & Hscr2).
change (ms_segs B) with zsegs in Hfr2, Hbk2, Hscr2, Hslot, Hslotw.
assert (Hqin : In (q, n) (user_blocks A')) by (rewrite Hbq1; apply in_or_app; right; left; reflexivity).
set (qa := ptr_addr L2 q) in *.
destruct (mr_blocks B MR LAWS L2 A' mem2 md2 q n 0 HMR2 Hqin ltac:(lia)) as (_ & Hq1 & Hq2 & _).
destruct (mr_blocks B MR LAWS L2 A' mem2 md2 q n (n - 1) HMR2 Hqin ltac:(lia)) as (_ & Hq3 & Hq4 & _).
fold qa in Hq1, Hq2, Hq3, Hq4.
destruct (mr_model B MR LAWS _ _ _ _ HMR2) as (Hh2 & Hlz2 & Hmat2).
assert (Hcs : forall r, callee_saved r -> getr regs2 (Z_to_bv 5 r) = getr regs1 (Z_to_bv 5 r)) by exact Hpres2.
assert (G22 : getr regs2 2%bv = Z_to_bv 64 (sp - 48)) by (rewrite <- G2; exact (Hcs 2 ltac:(unfold callee_saved; lia))).
assert (G28 : getr regs2 8%bv = Z_to_bv 64 n) by (rewrite <- G8; exact (Hcs 8 ltac:(unfold callee_saved; lia))).
assert (NO1 : forall a, alloc_ceiling <= a -> ~ owned B L A a)
  by (intros a Ha Ho; pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR1 Ho) as Hlo; clear -Ha Hlo; lia).
assert (NO2 : forall a, alloc_ceiling <= a -> ~ owned B L2 A' a)
  by (intros a Ha Ho; pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR2 Ho) as Hlo; clear -Ha Hlo; lia).
(* the frame outside posix_memalign's stack area and its result slot is kept *)
assert (F21 : forall a, (sp - 48 <= a < sp - 40 \/ sp - 32 <= a < sp) -> mbyte zsegs mem2 a = mbyte zsegs mem1 a /\
  (writable_at zsegs mem1 a <-> writable_at zsegs mem2 a)).
{ intros a Ha. apply Hfr2.
  - left. lia.
  - apply NO1. lia.
  - apply NO2. lia.
  - unfold scratch_k. rewrite Hsp1. unfold PM_STACK, CALLOC_STACK, ALLOC_STACK.
    intros [H|H]; [clear -Ha H; lia | pose proof ELO as E'; pose proof alloc_ceiling_val as A''; clear -Ha H E' A'' Hceil STKv; lia].
  - cbn [pm_E fst]. lia. }
(* ---------- run B: posix_memalign's return point -> ret ---------- *)
destruct (ml_runs_ok (fp_of ms1)) as (_ & HBc).
set (xsB := fun i : nat => match i with
  | O => Z_to_bv 64 qa | 1%nat => getr regs (Z_to_bv 5 (Z.of_nat 9))
  | 2%nat => getr regs (Z_to_bv 5 (Z.of_nat 8)) | 3%nat => getr regs (Z_to_bv 5 (Z.of_nat 1)) | _ => Z_to_bv 64 0 end).
set (EB := h_env regs2 (@fp_regs (fp_of ms1)) xsB).
set (eB := h_head ML_RET1 mlB).
set (msB := @mkst (fp_of ms1) regs2 (Z_to_bv 64 ML_RET1) mem2 (seg_rom zsegs)).
assert (HbB : base_val EB (Some 2%nat) = sp - 48).
{ cbn [base_val]. unfold EB. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). rewrite G22. apply u64_id. lia. }
assert (ExB : forall i, sv_denot EB (SOff (200 + i) 0) = xsB i) by (intros i; rewrite denot_off0; exact (h_ew_x regs2 _ xsB i)).
assert (ErB : forall r : nat, (r < 32)%nat -> sv_denot EB (SOff r 0) = getr regs2 (Z_to_bv 5 (Z.of_nat r))).
{ intros r Hr. rewrite denot_off0. unfold EB. rewrite h_ew_r by exact Hr. reflexivity. }
assert (HMB : mem_ok zsegs EB mem2 mlB).
{ apply mem_ok_one; [reflexivity|]. unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite HbB.
  split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
  constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]];
  intros i Hi0; assert (Hi : 0 <= i < 8) by exact Hi0; clear Hi0; cbn [c_off c_val];
  assert (Hk8 : (Z.to_nat i < 8)%nat) by lia.
  - exists (byte_of_word (xsB 0%nat) i). split; [cbn [cbyte]; exact (f_equal (fun w => Some (byte_of_word w i)) (ExB 0%nat))|].
    assert (Hslot' := Hslot). rewrite <- (u64_id qa ltac:(lia)) in Hslot'.
    replace (sp - 48 + 8 + i) with (sp - 40 + Z.of_nat (Z.to_nat i)) by lia.
    rewrite (Hslot' (Z.to_nat i) Hk8). f_equal. cbn [xsB]. rewrite le_byte_of_word by lia. f_equal. lia.
  - exists (byte_of_word (xsB 1%nat) i). split; [cbn [cbyte]; exact (f_equal (fun w => Some (byte_of_word w i)) (ExB 1%nat))|].
    replace (sp - 48 + 24 + i) with (sp + -24 + Z.of_nat (Z.to_nat i)) by lia. rewrite (proj1 (F21 (sp + -24 + Z.of_nat (Z.to_nat i)) ltac:(right; lia))).
    rewrite (Fs1 (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
  - exists (byte_of_word (xsB 2%nat) i). split; [cbn [cbyte]; exact (f_equal (fun w => Some (byte_of_word w i)) (ExB 2%nat))|].
    replace (sp - 48 + 32 + i) with (sp + -16 + Z.of_nat (Z.to_nat i)) by lia. rewrite (proj1 (F21 (sp + -16 + Z.of_nat (Z.to_nat i)) ltac:(right; lia))).
    rewrite (Fs0 (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
  - exists (byte_of_word (xsB 3%nat) i). split; [cbn [cbyte]; exact (f_equal (fun w => Some (byte_of_word w i)) (ExB 3%nat))|].
    replace (sp - 48 + 40 + i) with (sp + -8 + Z.of_nat (Z.to_nat i)) by lia. rewrite (proj1 (F21 (sp + -8 + Z.of_nat (Z.to_nat i)) ltac:(right; lia))).
    rewrite (Fra (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia. }
pose proof ((@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (fp_of ms1) ML_RET1 mlB xsB regs2 mem2 Hfrm1 HMB) as HSB0. fold EB eB msB in HSB0.
assert (HSB : st_okF zsegs EB (add_cond (add_cond eB cB1) cB2) msB).
{ apply st_okF_add_cond; [apply st_okF_add_cond; [exact HSB0|]|].
  - rewrite (ErB 10%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity).
    rewrite Ha02. cbn [branch_taken]. change (sv_denot EB (SLit 0)) with (Z_to_bv 64 0). apply bv_eqb_eq. reflexivity.
  - rewrite (ErB 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity).
    rewrite G28. cbn [branch_taken]. change (sv_denot EB (SLit 0)) with (Z_to_bv 64 0).
    destruct (bv_eqb (Z_to_bv 64 n) (Z_to_bv 64 0)) eqn:Heq; [|reflexivity].
    apply bv_eqb_eq in Heq. apply (f_equal bv_unsigned) in Heq. rewrite !u64_id in Heq by lia. clear -Heq Hn; lia. }
unfold mlB_chk in HBc. fold eB in HBc.
destruct (run_stopsU false 64 nostop (add_cond (add_cond eB cB1) cB2)) as [s5 st5] eqn:Hrun5.
destruct st5 as [| |why]; try discriminate HBc. destruct why; try discriminate HBc.
repeat rewrite andb_true_iff in HBc.
destruct HBc as (((((((Ht5 & Hkeep5) & Hisret) & R51) & R52) & R58) & R59) & R510).
apply sv_eqb_eq in R51. apply sv_eqb_eq in R52. apply sv_eqb_eq in R58. apply sv_eqb_eq in R59. apply sv_eqb_eq in R510.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 64 nostop EB _ s5 _ msB HSB Hrun5) as (ms5 & Hms5 & HS5 & _ & Hfr5).
cbv beta iota in HS5.
destruct (keepL_ok csM2 EB eB s5 msB ms5 Hkeep5 HSB0 HS5) as (Hcs5 & Hfp5 & Hrv5).
change (ms_regs msB) with regs2 in Hcs5. change (ms_mem msB) with mem2 in Hfr5.
change (ss_mem (add_cond (add_cond eB cB1) cB2)) with mlB in Hfr5.
pose proof (st_okF_regs_ok zsegs EB s5 ms5 HS5) as RB5.
pose proof HS5 as (_ & _ & _ & _ & Hfrm5 & _).
set (regs5 := ms_regs ms5) in *. set (mem5 := ms_mem ms5) in *.
assert (RG5 : forall r, getr regs5 (Z_to_bv 5 r) = sv_denot EB (rg s5 r)) by (intros r; unfold rg; apply RB5).
assert (G51 : getr regs5 (Z_to_bv 5 1) = getr regs (Z_to_bv 5 (Z.of_nat 1))) by (rewrite (RG5 1), R51; exact (ExB 3%nat)).
assert (G58 : getr regs5 (Z_to_bv 5 8) = getr regs (Z_to_bv 5 (Z.of_nat 8))) by (rewrite (RG5 8), R58; exact (ExB 2%nat)).
assert (G59 : getr regs5 (Z_to_bv 5 9) = getr regs (Z_to_bv 5 (Z.of_nat 9))) by (rewrite (RG5 9), R59; exact (ExB 1%nat)).
assert (G52 : getr regs5 (Z_to_bv 5 2) = getr regs (Z_to_bv 5 2)).
{ rewrite (RG5 2), R52. cbn [sv_denot]. change (bv_unsigned (ew EB 2)) with (base_val EB (Some 2%nat)). rewrite HbB.
  replace (sp - 48 + 48) with sp by lia. unfold sp, spZ. rewrite Z_to_bv_bv_unsigned. reflexivity. }
assert (G510 : getr regs5 (Z_to_bv 5 10) = Z_to_bv 64 qa) by (rewrite (RG5 10), R510; exact (ExB 0%nat)).
assert (HM52 : forall y : word, mem5 y = mem2 y).
{ intros y. apply Hfr5. intros (r & Hin & Hr). destruct Hin as [<-|[]]. cbn [r_base r_wlo r_whi] in Hr. clear -Hr; lia. }
pose proof (ret_step EB s5 ms5 HS5 Hrv5 Hisret) as Hms6.
assert (Hret5 : LinuxProcessSemantics.Common.Hoare.ret_ok (getr regs5 1%bv)) by (refine (eq_ind _ (fun w => LinuxProcessSemantics.Common.Hoare.ret_ok w) Hret _ _); symmetry; exact G51).
specialize (Hms6 Hret5).
apply (SR_msteps zsegs msB _ md2 _ Hh2 Hlz2 (msteps_trans zsegs _ _ _ Hms5 Hms6)).
apply SR_ret.
(* ---------- the return outcome ---------- *)
pose proof errno_v as EV.
assert (NBimg : forall a, in_img B a -> ~ (qa <= a < qa + n)).
{ intros a Hi Ha. apply (ax_blocks_img AX L2 A' mem2 md2 q n (a - qa) HMR2 Hqin ltac:(lia)).
  fold qa. replace (qa + (a - qa)) with a by lia. exact Hi. }
set (in_scr := fun a : Z => ((sp - ML_STK <=? a) && (a <? sp)) || ((errno_addr B <=? a) && (a <? errno_addr B + 4))).
assert (Hscr : forall a, in_scr a = true <-> scratch_k B ML_STK regs a).
{ intros a. unfold in_scr, scratch_k. fold sp. rewrite orb_true_iff, !andb_true_iff, !Z.leb_le, !Z.ltb_lt. tauto. }
set (memh := fun w : word => if in_scr (bv_unsigned w) then mem w else mem5 w).
assert (Hmh : forall a, 0 <= a < 2 ^ 64 -> memh (Z_to_bv 64 a) = if in_scr a then mem (Z_to_bv 64 a) else mem5 (Z_to_bv 64 a))
  by (intros a Ha; unfold memh; rewrite u64_id by exact Ha; reflexivity).
assert (CS : forall r, callee_saved r -> r = 2 \/ r = 8 \/ r = 9 \/ In r csM2)
  by (intros r Hr; unfold callee_saved in Hr; cbn [In csM2]; lia).
assert (G51' : getr regs5 1%bv = getr regs 1%bv) by exact G51.
assert (G510' : getr regs5 10%bv = Z_to_bv 64 qa) by exact G510.
exists (FS (fp_of ms5) L2 A' regs5 mem5 md2). left. split.
{ unfold NativeWorld.FnPc.FnForm.f_at. cbn [s_fx s_regs s_mem s_md]. change (ms_regs ms5) with regs5. change (ms_mem ms5) with mem5. rewrite G51'. reflexivity. }
unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk S_av_malloc sc_ret].
split; [|split].
- unfold NativeWorld.FnPc.FnForm.ret_std. cbn [s_fx s_L s_A s_regs s_mem s_md]. split; [|split].
  + split; [exact Hfrm5|]. intros r. change (reg_get (ms_fregs ms5) r = reg_get (@fp_regs fx) r).
    rewrite (Hfp5 r). change (reg_get (ms_fregs ms1) r = reg_get (@fp_regs fx) r). exact (Hfp1 r).
  + intros r Hr. destruct (CS r Hr) as [->|[->|[->|Hin]]].
    * exact G52.
    * exact G58.
    * exact G59.
    * rewrite (Hcs5 r Hin). rewrite (Hcs r Hr). exact (Hcs1' r Hin).
  + eapply (mr_frame B MR LAWS L2 A' mem2 mem5 md2 md2 HMR2).
    * intros a Ho. change (ms_segs B) with zsegs. unfold mbyte. rewrite HM52. reflexivity.
    * intros a Ho [b0 Hb0]. exists b0. rewrite HM52. exact Hb0.
    * intros p n0 i Hp Hi. destruct (mr_blocks B MR LAWS L2 A' mem2 md2 p n0 i HMR2 Hp Hi) as ([b0 Hb0] & _).
      exists b0. rewrite HM52. exact Hb0.
    * reflexivity.
    * exact Hh2.
    * exact Hlz2.
    * exact Hmat2.
    * reflexivity.
- intros x Hx. pose proof Hx as Hx'. unfold scratch_k in Hx'. change (spZ regs) with sp in Hx'.
  apply (proj2 (mem_eq_at mem2 mem5 x (HM52 _))).
  destruct (Z_lt_dec x (sp - 48)) as [Hl|Hl].
  + apply Hscr2. unfold scratch_k. rewrite Hsp1. unfold PM_STACK, CALLOC_STACK, ALLOC_STACK.
    destruct Hx' as [H|H]; [left; lia | right; exact H].
  + destruct Hx' as [H|H]; [| lia].
    destruct (Z_lt_dec x (sp - 40)) as [Hl2|Hl2]; [|destruct (Z_lt_dec x (sp - 32)) as [Hl3|Hl3]].
    * apply (proj1 (proj2 (F21 x ltac:(left; lia)))). replace x with (sp + -48 + (x - (sp - 48))) by lia. apply Hw1. lia.
    * apply Hslotw. lia.
    * apply (proj1 (proj2 (F21 x ltac:(right; lia)))). replace x with (sp + -48 + (x - (sp - 48))) by lia. apply Hw1. lia.
- exists (HS L2 A' memh md2). split.
  + unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_md h_mem s_L s_A s_md s_mem s_regs].
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
    intros a Ha Hns. assert (Hf : in_scr a = false) by (destruct (in_scr a) eqn:E1; [exfalso; apply Hns, Hscr, E1 | reflexivity]).
    destruct (mem_eq_at mem5 memh a ltac:(rewrite (Hmh a Ha), Hf; reflexivity)) as [M1 M2].
    split; [exact M1 | tauto].
  + unfold ml_ret. cbn [h_L h_A h_mem h_md]. exists q.
    split; [|split].
    * unfold NativeWorld.FnPc.FnForm2.hframe. cbn [h_L h_A h_mem h_md].
      split; [exact HW2|]. split; [exact HB2|]. split; [exact Hly2|]. split; [exact Hstab2|]. split; [exact Hvm2|].
      split.
      { intros a Ha No1 No2 _ _.
        assert (Ha64 : 0 <= a < 2 ^ 64).
        { destruct Ha as [Ha|Ha]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range a Ha) as Hir. lia. }
        destruct (in_scr a) eqn:Hsc.
        - destruct (mem_eq_at mem memh a ltac:(rewrite (Hmh a Ha64), Hsc; reflexivity)) as [M1 M2]. split; [exact M1 | exact M2].
        - assert (Hns : ~ scratch_k B ML_STK regs a) by (intros X; apply Hscr in X; congruence).
          unfold scratch_k in Hns. change (spZ regs) with sp in Hns.
          destruct (mem_eq_at mem5 memh a ltac:(rewrite (Hmh a Ha64), Hsc; reflexivity)) as [M1 M2].
          destruct (mem_eq_at mem2 mem5 a (HM52 _)) as [M3 M4].
          destruct (Hfr2 a ltac:(destruct Ha as [Ha|Ha]; [left; lia | right; exact Ha]) No1 No2
            ltac:(unfold scratch_k; rewrite Hsp1; unfold PM_STACK, CALLOC_STACK, ALLOC_STACK; intros [X|X]; apply Hns; [left; lia | right; exact X])
            ltac:(cbn [pm_E fst]; intros X; apply Hns; left; lia)) as [M5 M6].
          destruct (HFR1z a Ha64 ltac:(intros X; apply Hns; left; lia)) as [M7 M8].
          split; [rewrite M1, M3, M5; exact M7 | tauto]. }
      { intros p n0 i Hp Hp' Hi _. unfold hs in Hp, Hp' |- *. cbn [h_A h_L h_mem h_md s_L s_A s_mem s_md] in Hp, Hp' |- *.
        destruct (mr_blocks B MR LAWS L A mem md p n0 i HMR Hp Hi) as (_ & Hpl & Hph & _).
        pose proof (ax_blocks_img AX L A mem md p n0 i HMR Hp Hi) as Hpi.
        assert (Ha64 : 0 <= ptr_addr L p + i < 2 ^ 64) by lia.
        assert (Hsc : in_scr (ptr_addr L p + i) = false).
        { destruct (in_scr (ptr_addr L p + i)) eqn:E1; [|reflexivity]. exfalso. apply Hscr in E1. unfold scratch_k in E1.
          change (spZ regs) with sp in E1. destruct E1 as [E1|E1]; [lia | exact (Hpi (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img _ E1)))]. }
        unfold mbyte. rewrite (Hmh _ Ha64), Hsc, HM52. fold (mbyte zsegs mem2 (ptr_addr L p + i)).
        rewrite (Hbk2 p n0 i Hp Hp' Hi). exact (proj1 (HFR1z _ Ha64 ltac:(lia))). }
    * cbn [heap_steps]. exists tr, A'. split; [lia|]. split; [exact (cpath04_cpath _ _ _ Hpath)|].
      split; [exact HW2|]. split; [exists bq1, bq2; split; assumption | reflexivity].
    * rewrite G510'. apply u64_id. lia.
Qed.
End p.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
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
From NativeWorld.Exp Require Import AlBig4 PmGlue AlPre PmPre.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep FnChl FnForm FnForm2 FnMallocz.
Import ListNotations.
Open Scope Z_scope.
Ltac Zify.zify_convert_to_euclidean_division_equations_flag ::= constr:(true).
