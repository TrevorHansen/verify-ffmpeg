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
Local Notation NB := (@NativeWorld.Lib.Reusable.YN1f.NB native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation blk_disj := (@NativeWorld.Exp.LeafRel.blk_disj native_image_ctx) (only parsing).
Local Notation blocks_mid_distinct := (@NativeWorld.Exp.DrvPostS.blocks_mid_distinct native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation bytes_zero := (@NativeWorld.FnPc.FnForm.bytes_zero native_image_ctx) (only parsing).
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
Local Notation hzero := (@NativeWorld.FnPc.FnForm2.hzero native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation mem_ok_one := (@NativeWorld.FnPc.FnBase.mem_ok_one native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation regs3 := (@NativeWorld.Exp.ReaV11.regs3 native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
Local Notation ret_step := (@NativeWorld.FnPc.FnChl.ret_step native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation run_stopsU_sound := (@NativeWorld.Exp.DrvWSound.run_stopsU_sound native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation src0_img_range := (@NativeWorld.Lib.Reusable.YN0i.src0_img_range native_image_ctx) (only parsing).
Local Notation src0_memset := (@NativeWorld.Exp.Mset0.src0_memset native_image_ctx) (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation store_ok_of_present := (@NativeWorld.Exp.ReaW0b.store_ok_of_present native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnAvFreep FnChl FnForm FnForm2.
Import ListNotations.
Open Scope Z_scope.
Ltac Zify.zify_convert_to_euclidean_division_equations_flag ::= constr:(true).
(* FnMallocz (2026-11-13, site-alloc job): av_mallocz's summary contract and its proof against the code of the
   pinned VNULL binary (av_mallocz at 0x821e0: av_malloc inlined, then memset; libavutil/mem.c).
     void *av_mallocz(size_t size) { void *ptr = av_malloc(size); if (ptr) memset(ptr, 0, size); return ptr; }
     av_malloc: if (size > max_alloc_size) return NULL; if (size) if (posix_memalign(&ptr, 16, size)) ptr = NULL;
                if (!ptr && !size) ... av_malloc(1) ...; return ptr;
   The contract is the SUCCESS case under the room precondition: 0 < n < 2^62, n <= max_alloc_size (the 8 bytes at
   0x1f1dc8), __malloc_replaced = 0, the allocator already initialised, and the allocator state GRANTS the request
   (ok04 mgrant (malloc n A): the kit's room form; then malloc cannot return NULL, AlBig7/YO0n.malloc_cpath04_some).
   Return: one new block (q, n) (heap_steps [HAlloc q n]), its address in a0, its n bytes zero, the frame hframe with
   empty footprint and empty exempt set (memory outside the call's stack area and the allocator's blocks unchanged,
   kept blocks unchanged).  Stack: av_mallocz's 48-byte frame plus posix_memalign's PM_STACK (memset uses none).
   Proof: three generated instruction runs (entry -> posix_memalign; its return point -> memset; memset's return
   point -> ret, each checked by vm_compute), posix_memalign by the kit's realization hypothesis PMRA
   (pm16_realizes_all, discharged in the final theorems by vnull_PMRA), memset by the kit's proved src0_memset. *)
Definition AV_MALLOCZ : Z := 0x821e0.
Definition MZ_RET1 : Z := 0x82224.
Definition MZ_RET2 : Z := 0x82284.
Definition MAXA : Z := 0x1f1dc8.          (* max_alloc_size *)
Definition MZ_STK : Z := 48 + PM_STACK.

(* ---------- the contract ---------- *)
Definition mz_pre (h : hstate) (n : Z) : Prop :=
  0 < n < 2 ^ 62 /\ (exists v, 0 <= v < 2 ^ 64 /\ h8 h MAXA v /\ n <= v) /\
  (forall i, 0 <= i < 4 -> mbyte zsegs (h_mem h) (REPL + i) = Some (Z_to_bv 8 0)) /\
  st_init_done (h_A h) = true /\ ok04 mgrant (malloc n (h_A h)).
Section ct. Context {rc : RunCeil}.
Definition mz_ret (h : hstate) (n : Z) (h' : hstate) (r : Z) : Prop :=
  exists q, hframe (fun _ => False) (fun _ => False) h h' /\ heap_steps [HAlloc q n] (h_A h) (h_A h') /\
    r = ptr_addr (h_L h') q /\ hzero h' r n.
Definition S_av_mallocz : scontract Z := SC MZ_STK (fun n => [n]) (fun _ _ _ => False) mz_pre mz_ret s_noexit.
End ct.

(* ---------- the instruction runs (generated: computations, checked by the kernel) ---------- *)
Definition keepL (l : list Z) (e S : sstate) : bool :=
  forallb (fun r => sv_eqb (sr_get (ss_regs S) (Z_to_bv 5 r)) (sr_get (ss_regs e) (Z_to_bv 5 r))) l
  && forallb (fun n => sv_eqb (sfr_get (ss_fregs S) (Z_to_bv 5 (Z.of_nat n))) (sfr_get (ss_fregs e) (Z_to_bv 5 (Z.of_nat n)))) (seq 0 32)
  && match ss_resv S with None => true | Some _ => false end.
Lemma keepL_ok : forall l E e S ms ms1, keepL l e S = true -> st_okF zsegs E e ms -> st_okF zsegs E S ms1 ->
  (forall r, In r l -> getr (ms_regs ms1) (Z_to_bv 5 r) = getr (ms_regs ms) (Z_to_bv 5 r)) /\
  (forall r, reg_get (ms_fregs ms1) r = reg_get (ms_fregs ms) r) /\ ss_resv S = None.
Proof.
intros l E e S ms ms1 Hk He HS. unfold keepL in Hk. apply andb_true_iff in Hk as (Hk & Hr).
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
Definition csM : list Z := [3; 4; 19; 20; 21; 22; 23; 24; 25; 26; 27].
Definition csM2 : list Z := [3; 4; 18; 19; 20; 21; 22; 23; 24; 25; 26; 27].
Definition mzA : smem :=
  [YP09.mkRegion (Some 2%nat) (-48) 0 (-48) 0 [];
   YP09.mkRegion None MAXA (MAXA + 8) MAXA MAXA [mkChunk MAXA (CVal 8 (SOff 200 0))]].
Definition cA1 : acond := mkAC BC_GEU (SOff 200 0) (SOff 10 0).
Definition cA2 : acond := mkAC BC_NE (SOff 10 0) (SLit 0).
Definition mzB : smem := [YP09.mkRegion (Some 2%nat) 0 48 0 0 [mkChunk 0 (CVal 8 (SOff 200 0))]].
Definition cB1 : acond := mkAC BC_EQ (SOff 10 0) (SLit 0).
Definition cB2 : acond := mkAC BC_NE (SOff 8 0) (SLit 0).
Definition cB3 : acond := mkAC BC_NE (SOff 200 0) (SLit 0).
Definition mzC : smem := [YP09.mkRegion (Some 2%nat) 0 48 0 0
  [mkChunk 16 (CVal 8 (SOff 201 0)); mkChunk 24 (CVal 8 (SOff 202 0)); mkChunk 32 (CVal 8 (SOff 203 0)); mkChunk 40 (CVal 8 (SOff 204 0))]].
Definition rg (s : sstate) (r : Z) : sv := sr_get (ss_regs s) (Z_to_bv 5 r).
Definition svw (s : sstate) (b : option nat) (off : Z) (v : sv) : bool :=
  match svword_at (ss_mem s) b off with Some w => sv_eqb w v | None => false end.
Definition mzA_chk {fx : FPState} : bool :=
  let e := h_head AV_MALLOCZ mzA in
  let '(s1, st) := run_stopsU false 64 (fun s => ss_pc s =? PM_ENTRY) (add_cond (add_cond e cA1) cA2) in
  match st with
  | RS_running => (ss_pc s1 =? PM_ENTRY) && keepL csM e s1 &&
      sv_eqb (rg s1 1) (SLit MZ_RET1) && sv_eqb (rg s1 2) (SOff 2 (-48)) && sv_eqb (rg s1 8) (SOff 10 0) &&
      sv_eqb (rg s1 10) (SOff 2 (-48)) && sv_eqb (rg s1 11) (SLit 16) && sv_eqb (rg s1 12) (SOff 10 0) &&
      svw s1 (Some 2%nat) (-8) (SOff 1 0) && svw s1 (Some 2%nat) (-16) (SOff 8 0) &&
      svw s1 (Some 2%nat) (-24) (SOff 9 0) && svw s1 (Some 2%nat) (-32) (SOff 18 0) &&
      wrN (ss_mem s1) (Some 2%nat) (-48) 48 && bv_eqb (v_jalr (Z_to_bv 64 MZ_RET1) 0) (Z_to_bv 64 MZ_RET1)
  | _ => false
  end.
Definition mzB_chk {fx : FPState} : bool :=
  let e := h_head MZ_RET1 mzB in
  let '(s1, st) := run_stopsU false 64 (fun s => ss_pc s =? src0_A_memset) (add_cond (add_cond (add_cond e cB1) cB2) cB3) in
  match st with
  | RS_running => (ss_pc s1 =? src0_A_memset) && keepL csM2 e s1 &&
      sv_eqb (rg s1 1) (SLit MZ_RET2) && sv_eqb (rg s1 2) (SOff 2 0) && sv_eqb (rg s1 8) (SOff 8 0) &&
      sv_eqb (rg s1 9) (SOff 200 0) && sv_eqb (rg s1 10) (SOff 200 0) && sv_eqb (rg s1 11) (SLit 0) &&
      sv_eqb (rg s1 12) (SOff 8 0) && bv_eqb (v_jalr (Z_to_bv 64 MZ_RET2) 0) (Z_to_bv 64 MZ_RET2)
  | _ => false
  end.
Definition mzC_chk {fx : FPState} : bool :=
  let e := h_head MZ_RET2 mzC in
  let '(s1, st) := run_stopsU false 64 nostop e in
  match st with
  | RS_stopped (SR_jalr t) => sv_eqb t (SOff 204 0) && keepL csM e s1 && is_ret (ss_pc s1) &&
      sv_eqb (rg s1 1) (SOff 204 0) && sv_eqb (rg s1 2) (SOff 2 48) && sv_eqb (rg s1 8) (SOff 203 0) &&
      sv_eqb (rg s1 9) (SOff 202 0) && sv_eqb (rg s1 18) (SOff 201 0) && sv_eqb (rg s1 10) (SOff 9 0)
  | _ => false
  end.
Lemma mz_runs_ok : forall fx : FPState, @mzA_chk fx = true /\ @mzB_chk fx = true /\ @mzC_chk fx = true.
Proof. intros fx. vm_compute. repeat split. Qed.

Section p. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.

Theorem av_mallocz_ok : s_holds API S_av_mallocz AV_MALLOCZ.
Proof.
intros [fx L A regs mem md] n Hpre0.
unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnForm2.abi_pre, S_av_mallocz, hs in Hpre0.
cbn [sc_stk sc_a sc_fp sc_pre s_fx s_L s_A s_regs s_mem s_md h_L h_A h_mem h_md mz_pre] in Hpre0.
destruct Hpre0 as ((Hfrm & Harg & Hcpk) & _ & (Hn & (v & Hv64 & Hv & Hvn) & Hrepl & Hid & Hok)).
assert (Ha0 : getr regs 10%bv = Z_to_bv 64 n).
{ pose proof (Harg 0%nat n eq_refl ltac:(lia)) as H.
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) in H by (apply bv_eq; reflexivity). exact H. }
pose proof Hcpk as (HMR & HW & HB & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & _).
unfold NativeWorld.FnPc.FnForm.f_entry, NativeWorld.FnPc.FnForm.f_at. cbn [s_fx s_L s_A s_regs s_mem s_md].
destruct (mz_runs_ok fx) as (HA & HBc & _).
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
assert (STKv : MZ_STK = 48 + 8240) by reflexivity.
pose proof (u64_range (getr regs 2%bv)) as Hsp64. fold (spZ regs) in Hsp64.
set (sp := spZ regs) in *.
set (xs := fun i : nat => match i with O => Z_to_bv 64 v | _ => Z_to_bv 64 0 end).
set (E := h_env regs fp_regs xs).
set (e := h_head AV_MALLOCZ mzA).
set (ms := mkst regs (Z_to_bv 64 AV_MALLOCZ) mem (seg_rom zsegs)).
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
pose proof (h_st_ok AV_MALLOCZ mzA xs regs mem Hfrm HM) as HS0. fold E e ms in HS0.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh & Hlz & Hmat).
assert (HSA : st_okF zsegs E (add_cond (add_cond e cA1) cA2) ms).
{ apply st_okF_add_cond; [apply st_okF_add_cond; [exact HS0|]|].
  - rewrite Hx0, E10. cbn [branch_taken]. unfold bv_ltu. rewrite !u64_id by lia. apply negb_true_iff, Z.ltb_ge. lia.
  - rewrite E10. cbn [branch_taken]. change (sv_denot E (SLit 0)) with (Z_to_bv 64 0).
    destruct (bv_eqb (Z_to_bv 64 n) (Z_to_bv 64 0)) eqn:Heq; [|reflexivity].
    apply bv_eqb_eq in Heq. apply (f_equal bv_unsigned) in Heq. rewrite !u64_id in Heq by lia. clear -Heq Hn; lia. }
(* ---------- run A: entry -> posix_memalign ---------- *)
unfold mzA_chk in HA. fold e in HA.
destruct (run_stopsU false 64 (fun s => ss_pc s =? PM_ENTRY) (add_cond (add_cond e cA1) cA2)) as [s1 st] eqn:Hrun.
destruct st; try discriminate HA.
repeat rewrite andb_true_iff in HA.
destruct HA as (((((((((((((Hpc & Hkeep) & R1) & R2) & R8) & R10) & R11) & R12) & W8) & W16) & W24) & W32) & Hw48) & Hjr).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in R1. apply sv_eqb_eq in R2. apply sv_eqb_eq in R8. apply sv_eqb_eq in R10.
apply sv_eqb_eq in R11. apply sv_eqb_eq in R12.
unfold svw in W8, W16, W24, W32.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-8)) as [w|] eqn:Hsv8; [|discriminate W8]. apply sv_eqb_eq in W8. subst w.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-16)) as [w|] eqn:Hsv16; [|discriminate W16]. apply sv_eqb_eq in W16. subst w.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-24)) as [w|] eqn:Hsv24; [|discriminate W24]. apply sv_eqb_eq in W24. subst w.
destruct (svword_at (ss_mem s1) (Some 2%nat) (-32)) as [w|] eqn:Hsv32; [|discriminate W32]. apply sv_eqb_eq in W32. subst w.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 64 _ E _ s1 _ ms HSA Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr).
cbv beta iota in HS1.
destruct (keepL_ok csM E e s1 ms ms1 Hkeep HS0 HS1) as (Hcs1 & Hfp1 & Hrv).
change (ms_regs ms) with regs in Hcs1. change (ms_fregs ms) with fp_regs in Hfp1.
change (ms_mem ms) with mem in Hfr. change (ss_mem (add_cond (add_cond e cA1) cA2)) with mzA in Hfr.
pose proof (st_okF_mkst zsegs E s1 ms1 HS1 Hrv) as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_regs_ok zsegs E s1 ms1 HS1) as RB.
pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & _).
set (regs1 := ms_regs ms1) in *. set (mem1 := ms_mem ms1) in *.
assert (RG : forall r, getr regs1 (Z_to_bv 5 r) = sv_denot E (rg s1 r)) by (intros r; unfold rg; apply RB).
assert (G1 : getr regs1 1%bv = Z_to_bv 64 MZ_RET1) by (refine (eq_trans (RG 1) _); rewrite R1; reflexivity).
assert (G2 : getr regs1 2%bv = Z_to_bv 64 (sp - 48)).
{ refine (eq_trans (RG 2) _). rewrite R2. cbn [sv_denot]. change (bv_unsigned (ew E 2)) with (base_val E (Some 2%nat)). rewrite Hb2. reflexivity. }
assert (G8 : getr regs1 8%bv = Z_to_bv 64 n) by (refine (eq_trans (RG 8) _); rewrite R8; exact E10).
assert (G10 : getr regs1 10%bv = Z_to_bv 64 (sp - 48)).
{ refine (eq_trans (RG 10) _). rewrite R10. cbn [sv_denot]. change (bv_unsigned (ew E 2)) with (base_val E (Some 2%nat)). rewrite Hb2. reflexivity. }
assert (G11 : getr regs1 11%bv = Z_to_bv 64 16) by (refine (eq_trans (RG 11) _); rewrite R11; reflexivity).
assert (G12 : getr regs1 12%bv = Z_to_bv 64 n) by (refine (eq_trans (RG 12) _); rewrite R12; exact E10).
assert (Hsp1 : spZ regs1 = sp - 48) by (unfold spZ; rewrite G2; apply u64_id; lia).
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv8) as Fra. rewrite Hb2, (Er 1%nat ltac:(lia)) in Fra.
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv16) as Fs0. rewrite Hb2, (Er 8%nat ltac:(lia)) in Fs0.
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv24) as Fs1. rewrite Hb2, (Er 9%nat ltac:(lia)) in Fs1.
pose proof (svword_at_sound zsegs E mem1 (ss_mem s1) _ _ _ HM1 Hsv32) as Fs2. rewrite Hb2, (Er 18%nat ltac:(lia)) in Fs2.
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
assert (Hcs1' : forall r, In r csM -> getr regs1 (Z_to_bv 5 r) = getr regs (Z_to_bv 5 r)) by exact Hcs1.
assert (G4 : getr regs1 4%bv = getr regs 4%bv) by exact (Hcs1' 4 ltac:(cbn; tauto)).
assert (Hpre1 : call_pre_k B MR PM_STACK L A regs1 mem1 md).
{ unfold call_pre_k. split; [exact HMR1|]. split; [exact HW|]. split; [exact HB|].
  split; [rewrite G1; unfold LinuxProcessSemantics.Common.Hoare.ret_ok; apply bv_eqb_eq; exact Hjr|].
  rewrite Hsp1. split; [lia|]. split; [unfold PM_STACK, CALLOC_STACK, ALLOC_STACK; lia|]. split; [lia|].
  split; [intros a Ha; unfold PM_STACK, CALLOC_STACK, ALLOC_STACK in Ha; apply (proj2 (HFR1z a ltac:(lia) ltac:(lia))); apply Hstk; lia|].
  split; [rewrite G4; exact Htp|].
  split; [intros a Ha; apply (proj2 (HFR1z a ltac:(lia) ltac:(lia))); apply Herr; exact Ha|].
  intros Hf. cbn [h_A] in Hid. rewrite Hid in Hf. discriminate. }
assert (Hwres : forall i, 0 <= i < 8 -> writable_at (ms_segs B) mem1 (sp - 48 + i)).
{ intros i Hi. change (ms_segs B) with zsegs. replace (sp - 48 + i) with (sp + -48 + i) by lia. apply Hw1. lia. }
assert (Hrepl1 : forall i, 0 <= i < 4 -> mbyte (ms_segs B) mem1 (REPL + i) = Some (Z_to_bv 8 0)).
{ intros i Hi. change (ms_segs B) with zsegs. rewrite (proj1 (HFR1z (REPL + i) ltac:(unfold REPL; lia) ltac:(unfold REPL; lia))). exact (Hrepl i Hi). }
apply (SR_msteps zsegs ms ms1 md _ Hh Hlz Hms). rewrite Hshape. fold regs1 mem1.
change (seg_rom zsegs) with (seg_rom (ms_segs B)).
eapply SR_bind.
{ apply (mreal_SR04 zsegs _ _ _ (PMRA (fp_of ms1) L A regs1 mem1 md n (sp - 48) Hpre1 G10 G11 G12 ltac:(lia) ltac:(lia) ltac:(lia) Hwres Hrepl1)).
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
(* ---------- run B: posix_memalign's return point -> memset ---------- *)
set (xsB := fun i : nat => match i with O => Z_to_bv 64 qa | _ => Z_to_bv 64 0 end).
set (EB := h_env regs2 (@fp_regs (fp_of ms1)) xsB).
set (eB := h_head MZ_RET1 mzB).
set (msB := @mkst (fp_of ms1) regs2 (Z_to_bv 64 MZ_RET1) mem2 (seg_rom zsegs)).
assert (HbB : base_val EB (Some 2%nat) = sp - 48).
{ cbn [base_val]. unfold EB. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). rewrite G22. apply u64_id. lia. }
assert (EB0 : sv_denot EB (SOff 200 0) = Z_to_bv 64 qa) by (rewrite denot_off0; exact (h_ew_x regs2 _ xsB 0)).
assert (ErB : forall r : nat, (r < 32)%nat -> sv_denot EB (SOff r 0) = getr regs2 (Z_to_bv 5 (Z.of_nat r))).
{ intros r Hr. rewrite denot_off0. unfold EB. rewrite h_ew_r by exact Hr. reflexivity. }
assert (HMB : mem_ok zsegs EB mem2 mzB).
{ apply mem_ok_one; [reflexivity|]. unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite HbB.
  split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
  constructor; [|constructor].
  intros i Hi0. assert (Hi : 0 <= i < 8) by exact Hi0. clear Hi0. cbn [c_off c_val].
  exists (byte_of_word (Z_to_bv 64 qa) i). split; [cbn [cbyte]; rewrite EB0; reflexivity|].
  assert (Hslot' := Hslot). rewrite <- (u64_id qa ltac:(lia)) in Hslot'.
  replace (sp - 48 + 0 + i) with (sp - 48 + Z.of_nat (Z.to_nat i)) by lia.
  assert (Hk8 : (Z.to_nat i < 8)%nat) by lia.
  pose proof (Hslot' (Z.to_nat i) Hk8) as Hvi. rewrite Hvi. f_equal. rewrite le_byte_of_word by lia. f_equal. lia. }
pose proof ((@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (fp_of ms1) MZ_RET1 mzB xsB regs2 mem2 Hfrm1 HMB) as HSB0. fold EB eB msB in HSB0.
assert (HSB : st_okF zsegs EB (add_cond (add_cond (add_cond eB cB1) cB2) cB3) msB).
{ apply st_okF_add_cond; [apply st_okF_add_cond; [apply st_okF_add_cond; [exact HSB0|]|]|].
  - rewrite (ErB 10%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity).
    rewrite Ha02. cbn [branch_taken]. change (sv_denot EB (SLit 0)) with (Z_to_bv 64 0). apply bv_eqb_eq. reflexivity.
  - rewrite (ErB 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity).
    rewrite G28. cbn [branch_taken]. change (sv_denot EB (SLit 0)) with (Z_to_bv 64 0).
    destruct (bv_eqb (Z_to_bv 64 n) (Z_to_bv 64 0)) eqn:Heq; [|reflexivity].
    apply bv_eqb_eq in Heq. apply (f_equal bv_unsigned) in Heq. rewrite !u64_id in Heq by lia. clear -Heq Hn; lia.
  - rewrite EB0. cbn [branch_taken]. change (sv_denot EB (SLit 0)) with (Z_to_bv 64 0).
    destruct (bv_eqb (Z_to_bv 64 qa) (Z_to_bv 64 0)) eqn:Heq; [|reflexivity].
    apply bv_eqb_eq in Heq. apply (f_equal bv_unsigned) in Heq. rewrite !u64_id in Heq by lia. exfalso. exact (Hnz Heq). }
unfold mzB_chk in HBc. fold eB in HBc.
destruct (run_stopsU false 64 (fun s => ss_pc s =? src0_A_memset) (add_cond (add_cond (add_cond eB cB1) cB2) cB3)) as [s3 st3] eqn:Hrun3.
destruct st3; try discriminate HBc.
repeat rewrite andb_true_iff in HBc.
destruct HBc as (((((((((Hpc3 & Hkeep3) & R31) & R32) & R38) & R39) & R310) & R311) & R312) & Hjr3).
apply Z.eqb_eq in Hpc3. apply sv_eqb_eq in R31. apply sv_eqb_eq in R32. apply sv_eqb_eq in R38. apply sv_eqb_eq in R39.
apply sv_eqb_eq in R310. apply sv_eqb_eq in R311. apply sv_eqb_eq in R312.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 64 _ EB _ s3 _ msB HSB Hrun3) as (ms3 & Hms3 & HS3 & _ & Hfr3).
cbv beta iota in HS3.
destruct (keepL_ok csM2 EB eB s3 msB ms3 Hkeep3 HSB0 HS3) as (Hcs3 & Hfp3 & Hrv3).
change (ms_regs msB) with regs2 in Hcs3. change (ms_mem msB) with mem2 in Hfr3.
change (ss_mem (add_cond (add_cond (add_cond eB cB1) cB2) cB3)) with mzB in Hfr3.
pose proof (st_okF_mkst zsegs EB s3 ms3 HS3 Hrv3) as Hshape3. rewrite Hpc3 in Hshape3.
pose proof (st_okF_regs_ok zsegs EB s3 ms3 HS3) as RB3.
pose proof HS3 as (_ & _ & _ & _ & Hfrm3 & _).
set (regs3 := ms_regs ms3) in *. set (mem3 := ms_mem ms3) in *.
assert (RG3 : forall r, getr regs3 (Z_to_bv 5 r) = sv_denot EB (rg s3 r)) by (intros r; unfold rg; apply RB3).
assert (G31 : getr regs3 1%bv = Z_to_bv 64 MZ_RET2) by (refine (eq_trans (RG3 1) _); rewrite R31; reflexivity).
assert (G39 : getr regs3 9%bv = Z_to_bv 64 qa) by (refine (eq_trans (RG3 9) _); rewrite R39; exact EB0).
assert (G310 : getr regs3 10%bv = Z_to_bv 64 qa) by (refine (eq_trans (RG3 10) _); rewrite R310; exact EB0).
assert (G311 : getr regs3 11%bv = Z_to_bv 64 0) by (refine (eq_trans (RG3 11) _); rewrite R311; reflexivity).
assert (G312 : getr regs3 12%bv = Z_to_bv 64 n).
{ refine (eq_trans (RG3 12) _). rewrite R312, (ErB 8%nat ltac:(lia)).
  replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). exact G28. }
assert (G32 : getr regs3 2%bv = Z_to_bv 64 (sp - 48)).
{ refine (eq_trans (RG3 2) _). rewrite R32. cbn [sv_denot]. change (bv_unsigned (ew EB 2)) with (base_val EB (Some 2%nat)).
  rewrite HbB. f_equal. lia. }
assert (G38 : getr regs3 8%bv = Z_to_bv 64 n).
{ refine (eq_trans (RG3 8) _). rewrite R38, (ErB 8%nat ltac:(lia)).
  replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). exact G28. }
assert (HM32 : forall y : word, mem3 y = mem2 y).
{ intros y. apply Hfr3. intros (r & Hin & Hr). destruct Hin as [<-|[]]. cbn [r_base r_wlo r_whi] in Hr. clear -Hr; lia. }
(* ---------- memset(qa, 0, n): the kit's proved src0_memset ---------- *)
assert (Hst : store_ok src0segs mem3 (Z_to_bv 64 qa) (Z.to_nat n) = true).
{ change src0segs with (ms_segs B). apply store_ok_of_present; [| lia | lia].
  intros i Hi. destruct (mr_blocks B MR LAWS L2 A' mem2 md2 q n i HMR2 Hqin ltac:(lia)) as ([b0 Hb0] & _).
  exists b0. unfold mem3. rewrite HM32. exact Hb0. }
destruct (src0_memset (fx := fp_of ms3) (Z_to_bv 64 qa) (Z_to_bv 64 0) (Z_to_bv 64 n) (Z.to_nat n) mem3 (seg_rom src0segs) regs3
  G310 G311 G312 ltac:(rewrite u64_id by lia; lia) Hst ltac:(rewrite u64_id by lia; lia)) as (regs4 & Hms4 & G410 & Hfr4).
set (mem4 := wbytes mem3 (Z_to_bv 64 qa) (repeat (Z_to_bv 8 (bv_unsigned (Z_to_bv 64 0) mod 256)) (Z.to_nat n))) in *.
assert (HM4 : forall a, 0 <= a < 2 ^ 64 -> mem4 (Z_to_bv 64 a) =
  if (qa <=? a) && (a <? qa + n) then Some (Z_to_bv 8 0) else mem2 (Z_to_bv 64 a)).
{ intros a Ha. unfold mem4. rewrite wbytes_repeat_spec by (rewrite u64_id by lia; lia).
  rewrite !u64_id by lia. rewrite Z2Nat.id by lia. unfold mem3. rewrite HM32. reflexivity. }
assert (Hjr3' : v_jalr (getr regs3 1%bv) 0 = Z_to_bv 64 MZ_RET2) by (rewrite G31; apply bv_eqb_eq; exact Hjr3).
rewrite Hjr3' in Hms4.
change src0segs with zsegs in Hms4.
apply (SR_msteps zsegs msB ms3 md2 _ Hh2 Hlz2 Hms3). rewrite Hshape3. fold regs3 mem3.
apply (SR_msteps zsegs _ _ md2 _ Hh2 Hlz2 Hms4).
assert (BV : forall r : reg, (r = 11%bv -> False) -> (r = 12%bv -> False) -> (r = 13%bv -> False) -> (r = 14%bv -> False) ->
  (r = 15%bv -> False) -> (r = 16%bv -> False) -> getr regs4 r = getr regs3 r) by (intros r H1 H2 H3 H4 H5 H6; apply Hfr4; assumption).
assert (NE : forall a b : Z, 0 <= a < 32 -> 0 <= b < 32 -> a <> b -> Z_to_bv 5 a <> Z_to_bv 5 b).
{ intros a b Ha Hb Hab Heq. apply (f_equal bv_unsigned) in Heq. rewrite !Z_to_bv_unsigned in Heq. unfold bv_wrap in Heq.
  change (bv_modulus 5) with 32 in Heq. rewrite !Z.mod_small in Heq by lia. clear -Heq Hab; lia. }
assert (K43 : forall r, 0 <= r < 32 -> (r < 11 \/ 16 < r) -> getr regs4 (Z_to_bv 5 r) = getr regs3 (Z_to_bv 5 r)).
{ intros r Hr Hr2. apply BV; intros Heq.
  - apply (NE r 11); [lia|lia|lia|]. rewrite Heq. apply bv_eq. reflexivity.
  - apply (NE r 12); [lia|lia|lia|]. rewrite Heq. apply bv_eq. reflexivity.
  - apply (NE r 13); [lia|lia|lia|]. rewrite Heq. apply bv_eq. reflexivity.
  - apply (NE r 14); [lia|lia|lia|]. rewrite Heq. apply bv_eq. reflexivity.
  - apply (NE r 15); [lia|lia|lia|]. rewrite Heq. apply bv_eq. reflexivity.
  - apply (NE r 16); [lia|lia|lia|]. rewrite Heq. apply bv_eq. reflexivity. }
assert (G42 : getr regs4 2%bv = Z_to_bv 64 (sp - 48)) by (rewrite <- G32; exact (K43 2 ltac:(lia) ltac:(lia))).
assert (G49 : getr regs4 9%bv = Z_to_bv 64 qa) by (rewrite <- G39; exact (K43 9 ltac:(lia) ltac:(lia))).
(* ---------- run C: memset's return point -> ret ---------- *)
destruct (mz_runs_ok (fp_of ms3)) as (_ & _ & HCc).
set (xsC := fun i : nat => match i with
  | 1%nat => getr regs (Z_to_bv 5 (Z.of_nat 18)) | 2%nat => getr regs (Z_to_bv 5 (Z.of_nat 9))
  | 3%nat => getr regs (Z_to_bv 5 (Z.of_nat 8)) | 4%nat => getr regs (Z_to_bv 5 (Z.of_nat 1)) | _ => Z_to_bv 64 0 end).
set (EC := h_env regs4 (@fp_regs (fp_of ms3)) xsC).
set (eC := h_head MZ_RET2 mzC).
set (msC := @mkst (fp_of ms3) regs4 (Z_to_bv 64 MZ_RET2) mem4 (seg_rom zsegs)).
assert (HbC : base_val EC (Some 2%nat) = sp - 48).
{ cbn [base_val]. unfold EC. rewrite h_ew_r by lia.
  replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). rewrite G42. apply u64_id. lia. }
assert (M42 : forall a, 0 <= a < 2 ^ 64 -> ~ (qa <= a < qa + n) -> mbyte zsegs mem4 a = mbyte zsegs mem2 a /\
  (writable_at zsegs mem2 a <-> writable_at zsegs mem4 a)).
{ intros a Ha Hna. apply mem_eq_at. rewrite (HM4 a Ha).
  destruct ((qa <=? a) && (a <? qa + n)) eqn:Hc; [|reflexivity].
  apply andb_true_iff in Hc as [Hc1 Hc2]. apply Z.leb_le in Hc1. apply Z.ltb_lt in Hc2. clear -Hc1 Hc2 Hna; lia. }
assert (NO1 : forall a, alloc_ceiling <= a -> ~ owned B L A a)
  by (intros a Ha Ho; pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR1 Ho) as Hlo; clear -Ha Hlo; lia).
assert (NO2 : forall a, alloc_ceiling <= a -> ~ owned B L2 A' a)
  by (intros a Ha Ho; pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR2 Ho) as Hlo; clear -Ha Hlo; lia).
assert (F21 : forall a, sp - 40 <= a < sp -> mbyte zsegs mem2 a = mbyte zsegs mem1 a /\
  (writable_at zsegs mem1 a <-> writable_at zsegs mem2 a)).
{ intros a Ha. apply Hfr2.
  - left. lia.
  - apply NO1. lia.
  - apply NO2. lia.
  - unfold scratch_k. rewrite Hsp1. intros [H|H]; [clear -Ha H; lia | pose proof ELO as E'; pose proof alloc_ceiling_val as A''; clear -Ha H E' A'' Hceil STKv; lia].
  - cbn [pm_E fst]. lia. }
assert (FRM : forall a, sp - 40 <= a < sp -> mbyte zsegs mem4 a = mbyte zsegs mem1 a).
{ intros a Ha. rewrite (proj1 (M42 a ltac:(lia) ltac:(lia))). exact (proj1 (F21 a Ha)). }
assert (HMC : mem_ok zsegs EC mem4 mzC).
{ apply mem_ok_one; [reflexivity|]. unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite HbC.
  split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
  constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]];
  intros i Hi0; assert (Hi : 0 <= i < 8) by exact Hi0; clear Hi0; cbn [c_off c_val];
  assert (Hk8 : (Z.to_nat i < 8)%nat) by lia.
  - exists (byte_of_word (xsC 1%nat) i). split; [cbn [cbyte]; rewrite denot_off0; unfold EC; rewrite (h_ew_x regs4 _ xsC 1); reflexivity|].
    replace (sp - 48 + 16 + i) with (sp + -32 + Z.of_nat (Z.to_nat i)) by lia. rewrite FRM by lia.
    rewrite (Fs2 (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
  - exists (byte_of_word (xsC 2%nat) i). split; [cbn [cbyte]; rewrite denot_off0; unfold EC; rewrite (h_ew_x regs4 _ xsC 2); reflexivity|].
    replace (sp - 48 + 24 + i) with (sp + -24 + Z.of_nat (Z.to_nat i)) by lia. rewrite FRM by lia.
    rewrite (Fs1 (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
  - exists (byte_of_word (xsC 3%nat) i). split; [cbn [cbyte]; rewrite denot_off0; unfold EC; rewrite (h_ew_x regs4 _ xsC 3); reflexivity|].
    replace (sp - 48 + 32 + i) with (sp + -16 + Z.of_nat (Z.to_nat i)) by lia. rewrite FRM by lia.
    rewrite (Fs0 (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia.
  - exists (byte_of_word (xsC 4%nat) i). split; [cbn [cbyte]; rewrite denot_off0; unfold EC; rewrite (h_ew_x regs4 _ xsC 4); reflexivity|].
    replace (sp - 48 + 40 + i) with (sp + -8 + Z.of_nat (Z.to_nat i)) by lia. rewrite FRM by lia.
    rewrite (Fra (Z.to_nat i) Hk8). f_equal. rewrite le_byte_of_word by lia. f_equal. lia. }
pose proof ((@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (fp_of ms3) MZ_RET2 mzC xsC regs4 mem4 Hfrm3 HMC) as HSC0. fold EC eC msC in HSC0.
unfold mzC_chk in HCc. fold eC in HCc.
destruct (run_stopsU false 64 nostop eC) as [s5 st5] eqn:Hrun5.
destruct st5 as [| |why]; try discriminate HCc. destruct why; try discriminate HCc.
repeat rewrite andb_true_iff in HCc.
destruct HCc as ((((((((Ht5 & Hkeep5) & Hisret) & R51) & R52) & R58) & R59) & R518) & R510).
apply sv_eqb_eq in R51. apply sv_eqb_eq in R52. apply sv_eqb_eq in R58. apply sv_eqb_eq in R59. apply sv_eqb_eq in R518.
apply sv_eqb_eq in R510.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 64 nostop EC eC s5 _ msC HSC0 Hrun5) as (ms5 & Hms5 & HS5 & _ & Hfr5).
cbv beta iota in HS5.
destruct (keepL_ok csM EC eC s5 msC ms5 Hkeep5 HSC0 HS5) as (Hcs5 & Hfp5 & Hrv5).
change (ms_regs msC) with regs4 in Hcs5. change (ms_mem msC) with mem4 in Hfr5.
pose proof (st_okF_regs_ok zsegs EC s5 ms5 HS5) as RB5.
pose proof HS5 as (_ & _ & _ & _ & Hfrm5 & _).
set (regs5 := ms_regs ms5) in *. set (mem5 := ms_mem ms5) in *.
assert (RG5 : forall r, getr regs5 (Z_to_bv 5 r) = sv_denot EC (rg s5 r)) by (intros r; unfold rg; apply RB5).
assert (Exc : forall i, sv_denot EC (SOff (200 + i) 0) = xsC i) by (intros i; rewrite denot_off0; exact (h_ew_x regs4 _ xsC i)).
assert (G51 : getr regs5 (Z_to_bv 5 1) = getr regs (Z_to_bv 5 (Z.of_nat 1))) by (rewrite (RG5 1), R51; exact (Exc 4%nat)).
assert (G58 : getr regs5 (Z_to_bv 5 8) = getr regs (Z_to_bv 5 (Z.of_nat 8))) by (rewrite (RG5 8), R58; exact (Exc 3%nat)).
assert (G59 : getr regs5 (Z_to_bv 5 9) = getr regs (Z_to_bv 5 (Z.of_nat 9))) by (rewrite (RG5 9), R59; exact (Exc 2%nat)).
assert (G518 : getr regs5 (Z_to_bv 5 18) = getr regs (Z_to_bv 5 (Z.of_nat 18))) by (rewrite (RG5 18), R518; exact (Exc 1%nat)).
assert (G52 : getr regs5 (Z_to_bv 5 2) = getr regs (Z_to_bv 5 2)).
{ rewrite (RG5 2), R52. cbn [sv_denot]. change (bv_unsigned (ew EC 2)) with (base_val EC (Some 2%nat)). rewrite HbC.
  replace (sp - 48 + 48) with sp by lia. unfold sp, spZ. rewrite Z_to_bv_bv_unsigned. reflexivity. }
assert (G510 : getr regs5 (Z_to_bv 5 10) = Z_to_bv 64 qa).
{ rewrite (RG5 10), R510, denot_off0. unfold EC. rewrite h_ew_r by lia. exact G49. }
assert (HM54 : forall y : word, mem5 y = mem4 y).
{ intros y. apply Hfr5. intros (r & Hin & Hr). destruct Hin as [<-|[]]. cbn [r_base r_wlo r_whi] in Hr. clear -Hr; lia. }
pose proof (ret_step EC s5 ms5 HS5 Hrv5 Hisret) as Hms6.
assert (Hret5 : LinuxProcessSemantics.Common.Hoare.ret_ok (getr regs5 1%bv)) by (refine (eq_ind _ (fun w => LinuxProcessSemantics.Common.Hoare.ret_ok w) Hret _ _); symmetry; exact G51).
specialize (Hms6 Hret5).
apply (SR_msteps zsegs msC _ md2 _ Hh2 Hlz2 (msteps_trans zsegs _ _ _ Hms5 Hms6)).
apply SR_ret.
(* ---------- the return outcome ---------- *)
pose proof errno_v as EV.
assert (HM5 : forall a, 0 <= a < 2 ^ 64 -> mem5 (Z_to_bv 64 a) =
  if (qa <=? a) && (a <? qa + n) then Some (Z_to_bv 8 0) else mem2 (Z_to_bv 64 a)) by (intros a Ha; rewrite HM54; exact (HM4 a Ha)).
assert (NB : forall a, 0 <= a < 2 ^ 64 -> ~ (qa <= a < qa + n) -> mem5 (Z_to_bv 64 a) = mem2 (Z_to_bv 64 a)).
{ intros a Ha Hna. rewrite (HM5 a Ha). destruct ((qa <=? a) && (a <? qa + n)) eqn:Hc; [|reflexivity].
  apply andb_true_iff in Hc as [Hc1 Hc2]. apply Z.leb_le in Hc1. apply Z.ltb_lt in Hc2. clear -Hc1 Hc2 Hna; lia. }
assert (NBimg : forall a, in_img B a -> ~ (qa <= a < qa + n)).
{ intros a Hi Ha. apply (ax_blocks_img AX L2 A' mem2 md2 q n (a - qa) HMR2 Hqin ltac:(lia)).
  fold qa. replace (qa + (a - qa)) with a by lia. exact Hi. }
assert (NBhi : forall a, alloc_ceiling <= a -> ~ (qa <= a < qa + n)) by (intros a Ha Hb; clear -Ha Hb Hq4; lia).
set (in_scr := fun a : Z => ((sp - MZ_STK <=? a) && (a <? sp)) || ((errno_addr B <=? a) && (a <? errno_addr B + 4))).
assert (Hscr : forall a, in_scr a = true <-> scratch_k B MZ_STK regs a).
{ intros a. unfold in_scr, scratch_k. fold sp. rewrite orb_true_iff, !andb_true_iff, !Z.leb_le, !Z.ltb_lt. tauto. }
set (memh := fun w : word => if in_scr (bv_unsigned w) then mem w else mem5 w).
assert (Hmh : forall a, 0 <= a < 2 ^ 64 -> memh (Z_to_bv 64 a) = if in_scr a then mem (Z_to_bv 64 a) else mem5 (Z_to_bv 64 a))
  by (intros a Ha; unfold memh; rewrite u64_id by exact Ha; reflexivity).
assert (CS : forall r, callee_saved r -> r = 2 \/ r = 8 \/ r = 9 \/ r = 18 \/ In r csM)
  by (intros r Hr; unfold callee_saved in Hr; cbn [In csM]; lia).
assert (G51' : getr regs5 1%bv = getr regs 1%bv) by exact G51.
assert (G510' : getr regs5 10%bv = Z_to_bv 64 qa) by exact G510.
exists (FS (fp_of ms5) L2 A' regs5 mem5 md2). left. split.
{ unfold NativeWorld.FnPc.FnForm.f_at. cbn [s_fx s_regs s_mem s_md]. change (ms_regs ms5) with regs5. change (ms_mem ms5) with mem5. rewrite G51'. reflexivity. }
unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk S_av_mallocz sc_ret].
split; [|split].
- (* ret_std *)
  unfold NativeWorld.FnPc.FnForm.ret_std. cbn [s_fx s_L s_A s_regs s_mem s_md]. split; [|split].
  + split; [exact Hfrm5|]. intros r. change (reg_get (ms_fregs ms5) r = reg_get (@fp_regs fx) r).
    rewrite (Hfp5 r). change (reg_get (ms_fregs ms3) r = reg_get (@fp_regs fx) r). rewrite (Hfp3 r).
    change (reg_get (ms_fregs ms1) r = reg_get (@fp_regs fx) r). exact (Hfp1 r).
  + intros r Hr. destruct (CS r Hr) as [->|[->|[->|[->|Hin]]]].
    * exact G52.
    * exact G58.
    * exact G59.
    * exact G518.
    * rewrite (Hcs5 r Hin). assert (Hr32 : 0 <= r < 32 /\ (r < 11 \/ 16 < r)) by (cbn [In csM] in Hin; lia).
      rewrite (K43 r (proj1 Hr32) (proj2 Hr32)).
      rewrite (Hcs3 r ltac:(cbn [In csM csM2] in Hin |- *; tauto)). rewrite (Hcs r Hr). exact (Hcs1' r Hin).
  + eapply (mr_frame B MR LAWS L2 A' mem2 mem5 md2 md2 HMR2).
    * intros a Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR2 Ho) as Hlo. change (ms_segs B) with zsegs.
      unfold mbyte. rewrite (HM5 a ltac:(lia)). destruct ((qa <=? a) && (a <? qa + n)) eqn:Hc; [|reflexivity].
      exfalso. apply andb_true_iff in Hc as [Hc1 Hc2]. apply Z.leb_le in Hc1. apply Z.ltb_lt in Hc2.
      destruct (mr_blocks B MR LAWS L2 A' mem2 md2 q n (a - qa) HMR2 Hqin ltac:(lia)) as (_ & _ & _ & Hno).
      apply Hno. fold qa. replace (qa + (a - qa)) with a by lia. exact Ho.
    * intros a Ho [b0 Hb0]. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR2 Ho) as Hlo.
      unfold present. rewrite (HM5 a ltac:(lia)). destruct ((qa <=? a) && (a <? qa + n)); [eexists; reflexivity | exists b0; exact Hb0].
    * intros p n0 i Hp Hi. destruct (mr_blocks B MR LAWS L2 A' mem2 md2 p n0 i HMR2 Hp Hi) as ([b0 Hb0] & Hpl & Hph & _).
      unfold present. rewrite (HM5 (ptr_addr L2 p + i) ltac:(lia)). destruct ((qa <=? ptr_addr L2 p + i) && (ptr_addr L2 p + i <? qa + n)); [eexists; reflexivity | exists b0; exact Hb0].
    * reflexivity.
    * exact Hh2.
    * exact Hlz2.
    * exact Hmat2.
    * reflexivity.
- (* the call's stack area and errno are writable *)
  intros x Hx. pose proof Hx as Hx'. unfold scratch_k in Hx'. change (spZ regs) with sp in Hx'.
  assert (Hx64 : 0 <= x < 2 ^ 64) by (destruct Hx' as [H|H]; lia).
  assert (Hxb : ~ (qa <= x < qa + n)).
  { destruct Hx' as [H|H]; [apply NBhi; lia | apply NBimg; exact (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x H))]. }
  apply (proj2 (mem_eq_at mem2 mem5 x (NB x Hx64 Hxb))).
  destruct (Z_lt_dec x (sp - 48)) as [Hl|Hl].
  + apply Hscr2. unfold scratch_k. rewrite Hsp1. unfold PM_STACK, CALLOC_STACK, ALLOC_STACK. destruct Hx' as [H|H]; [left; lia | right; exact H].
  + destruct (Z_lt_dec x (sp - 40)) as [Hl2|Hl2].
    * apply Hslotw. destruct Hx' as [H|H]; [lia | lia].
    * destruct Hx' as [H|H]; [| lia].
      apply (proj1 (proj2 (F21 x ltac:(lia)))). replace x with (sp + -48 + (x - (sp - 48))) by lia. apply Hw1. lia.
- exists (HS L2 A' memh md2). split.
  + (* off_scratch *)
    unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_md h_mem s_L s_A s_md s_mem s_regs].
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
    intros a Ha Hns. assert (Hf : in_scr a = false) by (destruct (in_scr a) eqn:E1; [exfalso; apply Hns, Hscr, E1 | reflexivity]).
    destruct (mem_eq_at mem5 memh a ltac:(rewrite (Hmh a Ha), Hf; reflexivity)) as [M1 M2].
    split; [exact M1 | tauto].
  + (* the contract's return clause *)
    unfold mz_ret. cbn [h_L h_A h_mem h_md]. exists q.
    split; [|split; [|split]].
    * unfold NativeWorld.FnPc.FnForm2.hframe. cbn [h_L h_A h_mem h_md].
      split; [exact HW2|]. split; [exact HB2|]. split; [exact Hly2|]. split; [exact Hstab2|]. split; [exact Hvm2|].
      split.
      { intros a Ha No1 No2 _ _.
        assert (Ha64 : 0 <= a < 2 ^ 64).
        { destruct Ha as [Ha|Ha]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range a Ha) as Hir. lia. }
        assert (Hab : ~ (qa <= a < qa + n)) by (destruct Ha as [Ha|Ha]; [apply NBhi; lia | apply NBimg; exact Ha]).
        destruct (in_scr a) eqn:Hsc.
        - destruct (mem_eq_at mem memh a ltac:(rewrite (Hmh a Ha64), Hsc; reflexivity)) as [M1 M2]. split; [exact M1 | exact M2].
        - assert (Hns : ~ scratch_k B MZ_STK regs a) by (intros X; apply Hscr in X; congruence).
          unfold scratch_k in Hns. change (spZ regs) with sp in Hns.
          destruct (mem_eq_at mem5 memh a ltac:(rewrite (Hmh a Ha64), Hsc; reflexivity)) as [M1 M2].
          destruct (mem_eq_at mem2 mem5 a (NB a Ha64 Hab)) as [M3 M4].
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
        assert (Hpq : ptr_addr L2 p <> qa).
        { rewrite Hbq2 in Hp. exact (blocks_mid_distinct API L2 A' mem2 md2 bq1 bq2 q n p n0 HMR2 Hbq1 Hp ltac:(lia) ltac:(lia)). }
        assert (Hpq' : p <> q) by (intros ->; exact (Hpq eq_refl)).
        pose proof (Hstab2 p n0 Hp Hp') as Hst2.
        assert (Hnb : ~ (qa <= ptr_addr L p + i < qa + n)).
        { rewrite <- Hst2. exact (NativeWorld.Exp.LeafRel.blk_disj API E L2 A' mem2 md2 p n0 q n (ptr_addr L2 p + i) HMR2 Hp' Hqin Hpq' ltac:(lia)). }
        unfold mbyte. rewrite (Hmh _ Ha64), Hsc, (NB _ Ha64 Hnb). fold (mbyte zsegs mem2 (ptr_addr L p + i)).
        rewrite (Hbk2 p n0 i Hp Hp' Hi). exact (proj1 (HFR1z _ Ha64 ltac:(lia))). }
    * cbn [heap_steps]. exists tr, A'. split; [lia|]. split; [exact (cpath04_cpath _ _ _ Hpath)|].
      split; [exact HW2|]. split; [exists bq1, bq2; split; assumption | reflexivity].
    * rewrite G510'. apply u64_id. lia.
    * unfold NativeWorld.FnPc.FnForm2.hzero, NativeWorld.FnPc.FnForm.bytes_zero. cbn [h_mem]. rewrite G510', u64_id by lia. intros i Hi.
      destruct (mr_blocks B MR LAWS L2 A' mem2 md2 q n i HMR2 Hqin Hi) as (_ & Hil & Hih & _). fold qa in Hil, Hih.
      pose proof (ax_blocks_img AX L2 A' mem2 md2 q n i HMR2 Hqin Hi) as Hii. fold qa in Hii.
      assert (Hsc : in_scr (qa + i) = false).
      { destruct (in_scr (qa + i)) eqn:E1; [|reflexivity]. exfalso. apply Hscr in E1. unfold scratch_k in E1.
        change (spZ regs) with sp in E1. destruct E1 as [E1|E1]; [lia | exact (Hii (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img _ E1)))]. }
      unfold mbyte. rewrite (Hmh (qa + i) ltac:(lia)), Hsc, (HM5 (qa + i) ltac:(lia)).
      replace ((qa <=? qa + i) && (qa + i <? qa + n)) with true by (symmetry; apply andb_true_iff; split; [apply Z.leb_le | apply Z.ltb_lt]; lia).
      reflexivity.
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
From NativeWorld.FnPc Require Import FnAvFreep FnChl FnForm FnForm2.
Import ListNotations.
Open Scope Z_scope.
Ltac Zify.zify_convert_to_euclidean_division_equations_flag ::= constr:(true).
