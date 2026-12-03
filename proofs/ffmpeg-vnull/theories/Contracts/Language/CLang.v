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
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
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
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation R4 := (@NativeWorld.Exp.ReaY02.R4 native_image_ctx) (only parsing).
Local Notation S1 := (@NativeWorld.Exp.ReaW0e.S1 native_image_ctx) (only parsing).
Local Notation S2 := (@NativeWorld.Exp.ReaW0e.S2 native_image_ctx) (only parsing).
Local Notation bytes_zero := (@NativeWorld.FnPc.FnForm.bytes_zero native_image_ctx) (only parsing).
Local Notation fc_holds := (@NativeWorld.FnPc.FnForm.fc_holds native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation fld8 := (@NativeWorld.FnPc.FnForm.fld8 native_image_ctx) (only parsing).
Local Notation h8 := (@NativeWorld.FnPc.FnForm2.h8 native_image_ctx) (only parsing).
Local Notation hrange := (@NativeWorld.FnPc.FnForm2.hrange native_image_ctx) (only parsing).
Local Notation hsame := (@NativeWorld.FnPc.FnForm2.hsame native_image_ctx) (only parsing).
Local Notation hzero := (@NativeWorld.FnPc.FnForm2.hzero native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.FnPc Require Import FnAvFreep FnForm FnAvFreep2 FnForm2.
(* CLang: the vocabulary the contract-language generator (bench-hard/2026-11-12_contract_lang/gen) targets, on top of
   the summary-contract form of FnForm2 (scontract, hsame, hframe, heap_steps, blk_at, hrange, hzero).
     rd / rds        a little-endian field of n bytes read as an unsigned / signed integer;
     freed_set       the bytes of the blocks live at entry and not at return (the exempt set of a frame whose freed
                     blocks are counted, not named);
     s_holds_map     a summary contract follows from another one through a map of the (ghost) arguments. *)
Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Definition rd (h : hstate) (n a v : Z) : Prop :=
  0 <= v < 2 ^ (8 * n) /\
  forall k, (k < Z.to_nat n)%nat -> mbyte zsegs (h_mem h) (a + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v (Z.to_nat n) k)).
Definition sgn (bits v : Z) : Z := if v <? 2 ^ (bits - 1) then v else v - 2 ^ bits.
Definition rds (h : hstate) (n a v : Z) : Prop := exists u, rd h n a u /\ v = sgn (8 * n) u.
Definition cl_align (x a : Z) : Z := Z.quot (x + a - 1) a * a.
Definition freed_set (h h' : hstate) : Z -> Prop :=
  fun x => exists p n, In (p, n) (user_blocks (h_A h)) /\ ~ In (p, n) (user_blocks (h_A h')) /\ rng (ptr_addr (h_L h) p) n x.
(* valid(p, n): n bytes of writable user memory that lie on the stack side (at or above the allocator's ceiling) or
   inside one live block.  The location is what lets a contract say that the bytes keep their contents across an
   allocator call (libc's frame speaks about high addresses and about kept blocks, nothing else); found while deriving
   av_freep's summary from its proved register-level contract (CLSummary). *)
Definition located (h : hstate) (p n : Z) : Prop :=
  alloc_ceiling <= p \/
  exists pb nb, In (pb, nb) (user_blocks (h_A h)) /\ ptr_addr (h_L h) pb <= p /\ p + n <= ptr_addr (h_L h) pb + nb.
Definition hvalid (h : hstate) (p n : Z) : Prop := hrange h p n /\ located h p n.
(* the footprint item "heap": every address below the allocator's ceiling (blocks, allocator memory, the image with its
   globals).  A contract that writes "heap" still promises that the stack side is untouched. *)
Definition heap_side (x : Z) : Prop := x < alloc_ceiling.
(* the number of live blocks, as an integer *)
Definition nblk (h : hstate) : Z := Z.of_nat (length (user_blocks (h_A h))).
Definition no_fp : Z -> Prop := fun _ => False.
Definition any_fp : Z -> Prop := fun _ => True.
(* counted heap change: some sequence of heap events with nA allocations and nF frees *)
Definition heap_cnt (nA nF : Z) (h h' : hstate) (evs : list hev) : Prop :=
  heap_steps evs (h_A h) (h_A h') /\ Z.of_nat (nalloc evs) = nA /\ Z.of_nat (nfree evs) = nF.
Lemma heap_cnt_count : forall nA nF h h' evs, heap_cnt nA nF h h' evs ->
  Z.of_nat (length (user_blocks (h_A h'))) = Z.of_nat (length (user_blocks (h_A h))) + nA - nF.
Proof. intros nA nF h h' evs (H & E1 & E2). pose proof (heap_steps_count _ _ _ H). lia. Qed.

Definition hMR (h : hstate) : Prop := aa_MR API (h_L h) (h_A h) (h_mem h) (h_md h).
(* a summary contract follows from another through a map of the arguments; every side condition may use the
   allocator invariant of the entry state (to_fc demands it) *)
Lemma s_holds_map : forall {A1 A2 : Type} (S1 : scontract A1) (S2 : scontract A2) (f : A2 -> A1) pc,
  sc_stk S2 = sc_stk S1 -> (forall a, sc_a S2 a = sc_a S1 (f a)) ->
  (forall h a x, hMR h -> sc_pre S2 h a -> sc_fp S1 h (f a) x -> sc_fp S2 h a x) ->
  (forall h a, hMR h -> sc_pre S2 h a -> sc_pre S1 h (f a)) ->
  (forall h a h' r, hMR h -> sc_pre S2 h a -> sc_ret S1 h (f a) h' r -> sc_ret S2 h a h' r) ->
  (forall h a h' x, hMR h -> sc_pre S2 h a -> sc_exit S1 h (f a) h' x -> sc_exit S2 h a h' x) ->
  s_holds API S1 pc -> s_holds API S2 pc.
Proof.
intros A1 A2 S1 S2 f pc Es Ea Hfp Hpre Hret Hex H s a (Habi & Hsc & Hp).
unfold NativeWorld.FnPc.FnForm2.s_holds, NativeWorld.FnPc.FnForm.fc_holds in H.
assert (HM : hMR (hs s)) by (destruct Habi as (_ & _ & (HM & _)); exact HM).
assert (P1 : NativeWorld.FnPc.FnForm.fc_pre (to_fc API S1) s (f a)).
{ cbn [NativeWorld.FnPc.FnForm2.to_fc NativeWorld.FnPc.FnForm.fc_pre]. rewrite <- Es, <- Ea. split; [exact Habi|]. split; [|exact (Hpre _ _ HM Hp)].
  intros x Hx. apply Hsc. exact (Hfp _ _ _ HM Hp Hx). }
eapply SR_mono; [exact (H s (f a) P1)|].
intros c' (s' & [(E & R) | (xpc & E & X)]); exists s'; [left | right].
- split; [exact E|]. cbn [NativeWorld.FnPc.FnForm2.to_fc fc_ret] in R |- *. rewrite <- Es in R. destruct R as (R1 & R2 & h' & R3 & R4).
  split; [exact R1|]. split; [exact R2|]. exists h'. split; [exact R3 | exact (Hret _ _ _ _ HM Hp R4)].
- exists xpc. split; [exact E|]. cbn [NativeWorld.FnPc.FnForm2.to_fc fc_exit] in X |- *. rewrite <- Es in X. destruct X as (X1 & h' & X3 & X4).
  split; [exact X1|]. exists h'. split; [exact X3 | exact (Hex _ _ _ _ HM Hp X4)].
Qed.
Lemma le_byte_zero : forall w k, le_byte 0 w k = 0.
Proof. intros w k. unfold le_byte. rewrite Z.mod_0_l by (apply Z.pow_nonzero; lia). rewrite Z.shiftr_0_l. reflexivity. Qed.
Lemma rd8_h8 : forall h a v, rd h 8 a v <-> (0 <= v < 2 ^ 64 /\ h8 h a v).
Proof. intros h a v. unfold rd, NativeWorld.FnPc.FnForm2.h8, NativeWorld.FnPc.FnForm.fld8, word_mem. change (8 * 8) with 64. change (Z.to_nat 8) with 8%nat. tauto. Qed.
Lemma rd8_zero : forall h a, rd h 8 a 0 <-> hzero h a 8.
Proof.
intros h a. unfold rd, NativeWorld.FnPc.FnForm2.hzero, NativeWorld.FnPc.FnForm.bytes_zero. change (Z.to_nat 8) with 8%nat. split.
- intros (_ & H) i Hi. specialize (H (Z.to_nat i) ltac:(lia)). rewrite le_byte_zero in H. replace (a + Z.of_nat (Z.to_nat i)) with (a + i) in H by lia. exact H.
- intros H. split; [lia|]. intros k Hk. rewrite le_byte_zero. apply H. lia.
Qed.
Lemma blk_at_addr : forall h p a n, hMR h -> blk_at h p a n -> 4096 <= a.
Proof. intros h p a n HM (Hin & <-). exact (proj1 (mr_blocks_range B _ (aa_laws API) _ _ _ _ p n HM Hin)). Qed.
Lemma hsame_nblk : forall fp h h', hsame fp h h' -> nblk h' = nblk h.
Proof. intros fp h h' (_ & E & _). unfold nblk. rewrite E. reflexivity. Qed.
Lemma steps_nblk : forall evs h h', heap_steps evs (h_A h) (h_A h') -> nblk h' = nblk h + Z.of_nat (nalloc evs) - Z.of_nat (nfree evs).
Proof. intros evs h h' H. pose proof (heap_steps_count _ _ _ H). unfold nblk. lia. Qed.
End c.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
