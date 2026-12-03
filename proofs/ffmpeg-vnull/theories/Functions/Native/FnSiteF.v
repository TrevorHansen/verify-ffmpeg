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
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HA1 := (@NativeWorld.Lib.Reusable.YN1f.HA1 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Hctx := (@NativeWorld.Lib.Reusable.YN1s.Hctx native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation RelL := (@NativeWorld.Exp.DrvLRRel.RelL native_image_ctx) (only parsing).
Local Notation S1 := (@NativeWorld.Exp.ReaW0e.S1 native_image_ctx) (only parsing).
Local Notation S2 := (@NativeWorld.Exp.ReaW0e.S2 native_image_ctx) (only parsing).
Local Notation S3 := (@NativeWorld.Exp.ReaW0e.S3 native_image_ctx) (only parsing).
Local Notation S4 := (@NativeWorld.Exp.ReaW0e.S4 native_image_ctx) (only parsing).
Local Notation S5 := (@NativeWorld.Exp.ReaW0e.S5 native_image_ctx) (only parsing).
Local Notation S7 := (@NativeWorld.Exp.ReaW0e.S7 native_image_ctx) (only parsing).
Local Notation X2 := (@NativeWorld.Lib.Reusable.YN1u.X2 native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation blk_disj := (@NativeWorld.Exp.LeafRel.blk_disj native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation errno_v := (@NativeWorld.Exp.LeafRel.errno_v native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_holds_use := (@NativeWorld.FnPc.FnForm.fc_holds_use native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation frame_writableL := (@NativeWorld.Exp.DrvLRRel.frame_writableL native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation protL := (@NativeWorld.Exp.DrvLRRel.protL native_image_ctx) (only parsing).
Local Notation rel_wrL_v := (@NativeWorld.FnPc.FnSiteG.rel_wrL_v native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation src0_img_range := (@NativeWorld.Lib.Reusable.YN0i.src0_img_range native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation vis_eq := (@NativeWorld.FnPc.FnSiteG.vis_eq native_image_ctx) (only parsing).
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
(* FnSiteF (2026-11-13, site-rules job): the generic call rule for summary contracts, class F ("frees one named
   block"): the heap-changing counterpart of FnSiteG.gsite.
   hframe_call_post_k  THE BRIDGE: the return outcome of a summary (to_fc: ret_std, the stack area writable, a heap
                       view h' that agrees with the state outside the stack area) whose heap view satisfies
                       FnForm2.hframe with an empty footprint and exempt set X, relative to a memory m1, gives
                       libc's own call_post_k with exempt set X from m1.  From there the kit's call lemmas apply
                       (CallK.st_ok_after_call_k).  Used for class F here; the same bridge serves allocation.
   rel_dropL           the kit's rel_freeL without its free_hints / FREE_PC premises: the relation to the harness
                       entry across a call that removes one ghost block.
   gsiteF              for ANY summary contract S with s_holds S PC and any adapter N with fs_ok N: at a state
                       that passes gsiteF_check, continuations are entered at the return pattern with the block of
                       atom fs_kb dropped from the ghost heap, and the resource invariant RK is carried across. *)

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Lemma hframe_call_post_k : forall stk (X : Z -> Prop) fx L A regs mem m1 md fx' L' A' regs' mem' md' h',
  alloc_ceiling + stk <= spZ regs ->
  MR L A m1 md ->
  ret_std API (FS fx L A regs mem md) (FS fx' L' A' regs' mem' md') ->
  (forall x, scratch_k B stk regs x -> writable_at zsegs mem' x) ->
  off_scratch (FS fx L A regs mem md) stk h' (FS fx' L' A' regs' mem' md') ->
  hframe (fun _ => False) X (HS L A m1 md) h' ->
  call_post_k B MR stk L A regs m1 md X L' A' regs' mem' md'.
Proof.
intros stk X fx L A regs mem m1 md fx' L' A' regs' mem' md' [hL hA hm hmd] Hsplo HMR1 (Hfp & Hpres & HMR') Hscrw
  (EL & EA & Emd & Hoff) (HW' & HB' & Hly & Hstab & Hvm & Hfr & Hbk).
cbn [s_L s_A s_md s_mem s_regs s_fx h_L h_A h_md h_mem] in *. subst hL hA hmd.
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO. pose proof NativeWorld.Exp.PostK.img_low as ILO.
assert (NS1 : forall a, a < alloc_ceiling -> ~ in_img B a -> ~ scratch_k B stk regs a).
{ intros a Ha Hni Hs. unfold scratch_k in Hs. destruct Hs as [Hs|Hs]; [lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img a Hs)))]. }
unfold call_post_k. change (ms_segs B) with zsegs.
split; [exact HMR'|]. split; [exact HW'|]. split; [exact HB'|]. split; [exact Hly|]. split; [exact Hstab|].
split; [exact Hpres|]. split; [exact Hvm|].
split.
{ intros a Ha No1 No2 Nsc NX. destruct (Hfr a Ha No1 No2 NX (fun F => F)) as [P1 P2].
  assert (Hr : 0 <= a < 2 ^ 64).
  { destruct Ha as [Ha|Ha]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range a Ha) as Hir. lia. }
  destruct (Hoff a Hr Nsc) as [Q1 Q2]. split; [exact (eq_trans (eq_sym Q1) P1) | rewrite P2; exact Q2]. }
split; [|exact Hscrw].
intros p n i I1 I2 Hi. rewrite <- (Hbk p n i I1 I2 Hi (fun F => F)).
destruct (mr_blocks B MR LAWS L A m1 md p n i HMR1 I1 Hi) as (_ & Hlo & Hhi & _).
pose proof (ax_blocks_img AX L A m1 md p n i HMR1 I1 Hi) as Hni.
symmetry. exact (proj1 (Hoff (ptr_addr L p + i) ltac:(lia) (NS1 (ptr_addr L p + i) ltac:(lia) Hni))).
Qed.

Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

Lemma rel_dropL : forall E E' rs rs' m1 m' md md' L L' A A' gb k k' kb p n lo hi,
RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E rs m1 md L A gb k -> HeapInv E L A gb k -> MR L A m1 md ->
env_agree k E E' -> (k <= k')%nat ->
blk_size gb kb = Some n -> In (p, n) (user_blocks A) -> ptr_addr L p = bv_unsigned (ew E kb) ->
(exists vm', md' = with_vmmaps vm' md) ->
(forall q sz, In (q, sz) (user_blocks A) -> q <> p -> In (q, sz) (user_blocks A') /\ ptr_addr L' q = ptr_addr L q) ->
(forall q sz i, In (q, sz) (user_blocks A) -> q <> p -> 0 <= i < sz ->
  mbyte zsegs m' (ptr_addr L q + i) = mbyte zsegs m1 (ptr_addr L q + i)) ->
(forall a, lo <= a < hi -> in_wrange E rs a) ->
(forall a, (alloc_ceiling <= a < 2 ^ 64 \/ (in_img B a /\ ~ static_owned B a /\ ~ (ms_ctx B <= a < ms_ctx B + CTX_SIZE))) ->
  ~ (lo <= a < hi) -> ~ (errno_addr B <= a < errno_addr B + 4) ->
  mbyte zsegs m' a = mbyte zsegs m1 a /\ (writable_at zsegs m1 a <-> writable_at zsegs m' a)) ->
(forall a, (lo <= a < hi) \/ (errno_addr B <= a < errno_addr B + 4) -> writable_at zsegs m' a) ->
(forall a, in_wrange E' rs' a -> in_wrange E rs a) ->
RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E' rs' m' md' L' A' (drop_gb kb gb) k'.
Proof.
intros E E' rs rs' m1 m' md md' L L' A A' gb k k' kb p n lo hi
  (HM0 & HST & Hsp0 & Hk & HE & HMD & HEB & HGB & HP & HB & HS & HWR) (HH1 & HND & HDA) HMR HA2 Hkk Hbsz Hp Hpa Hvm Hkeep Hbk
  CALLEE FA FS HWsub.
pose proof alloc_ceiling_val as ACV. pose proof ceil_v as CV. pose proof errno_v as EV.
assert (Hkb := blk_size_In _ _ _ Hbsz).
assert (Hpn : ~ keptL E0 L0 A0 gb0 p).
{ intros Hkp. destruct (HGB _ _ Hkb) as (p2 & Hp2 & Hp2a & Hp2n). destruct (HH1 _ _ Hkb) as (_ & Hn0 & _).
  assert (Hne : p <> p2) by (intros <-; exact (Hp2n Hkp)).
  apply (NativeWorld.Exp.LeafRel.blk_disj API E0 L A m1 md p n p2 n (ptr_addr L p) HMR Hp Hp2 Hne ltac:(lia)). lia. }
assert (ENT : forall q0 sz0, In (q0, sz0) (user_blocks A0) -> okbL E0 L0 gb0 q0 -> q0 <> p)
  by (intros q0 sz0 Hq0 Hok ->; apply Hpn; split; [exists sz0; exact Hq0 | exact Hok]).
assert (NE : forall a, protL E0 gb0 STK a -> ~ (errno_addr B <= a < errno_addr B + 4)).
{ intros a [(X & _)|(_ & _ & _ & X)] Y; [lia | apply X; right; left; exact Y]. }
split; [exact HM0|]. split; [exact HST|]. split; [exact Hsp0|]. split; [lia|].
split.
{ destruct HE as [HE1 HE2]. destruct HA2 as [HA1 HA2']. split; [| congruence].
  intros n0 Hn0. rewrite (HA1 n0 ltac:(lia)). exact (HE1 n0 Hn0). }
split; [destruct HMD as (vm & ->); destruct Hvm as (vm' & ->); exists vm'; apply with_vmmaps_twice|].
split.
{ intros q0 sz0 Hq0 Hok. destruct (HEB q0 sz0 Hq0 Hok) as (H1 & H2). destruct (Hkeep q0 sz0 H1 (ENT q0 sz0 Hq0 Hok)) as (H3 & H4).
  split; [exact H3 | congruence]. }
split.
{ intros a s Hin. unfold drop_gb in Hin. apply filter_In in Hin as [Hin Hne]. cbn [fst] in Hne.
  apply negb_true_iff, Nat.eqb_neq in Hne.
  destruct (HGB a s Hin) as (p' & Hp' & Hp'a & Hp'n).
  assert (Hpp : p' <> p).
  { intros ->. apply (HDA a s kb n Hin Hkb Hne). rewrite <- Hp'a, <- Hpa. reflexivity. }
  destruct (Hkeep p' s Hp' Hpp) as (H1 & H2). exists p'. split; [exact H1|]. split; [| exact Hp'n].
  rewrite H2, Hp'a. rewrite (proj1 HA2 a (proj1 (HH1 a s Hin))). reflexivity. }
split.
{ intros a Ha. destruct (HP a Ha) as [H1 H2].
  assert (Hnc : ~ (lo <= a < hi)) by (intros X; exact (proj1 (HWR a (CALLEE a X)) Ha)).
  assert (Hc : alloc_ceiling <= a < 2 ^ 64 \/ (in_img B a /\ ~ static_owned B a /\ ~ (ms_ctx B <= a < ms_ctx B + CTX_SIZE)))
    by (destruct Ha as [(X & _)|(X1 & X2 & X3 & _)]; [left; exact X | right; auto]).
  destruct (FA a Hc Hnc (NE a Ha)) as [F1 F2]. rewrite F1. split; [exact H1|]. rewrite H2. exact F2. }
split.
{ intros a Ha. destruct Ha as (q0 & sz0 & Hq0 & Hok & Ha). destruct (HEB q0 sz0 Hq0 Hok) as (H1 & H2).
  replace a with (ptr_addr L q0 + (a - ptr_addr L q0)) by lia.
  rewrite (Hbk q0 sz0 (a - ptr_addr L q0) H1 (ENT q0 sz0 Hq0 Hok) ltac:(lia)).
  replace (ptr_addr L q0 + (a - ptr_addr L q0)) with a by lia. apply HB. exists q0, sz0. auto. }
split.
{ apply (frame_writableL E0 STK m1 m' lo hi (fun _ => False) HST Hsp0 HS); [| exact FS | intros a []| intros a; right; intros []].
  intros a Ha Hx Hy _. exact (FA a Ha Hx Hy). }
intros a Ha. apply HWR. exact (HWsub a Ha).
Qed.

Section rule.
Variable Args : Type.
Variable S : scontract Args.
Variable PC : Z.
Hypothesis SH : s_holds API S PC.
Hypothesis STK0 : 0 <= sc_stk S.

Record fsite := FSt {
  fs_chk : sstate -> list (nat * sv) -> nat -> bool;   (* the contract-specific part of the site check *)
  fs_mem : sstate -> smem;                              (* the memory pattern after the contract's footprint writes *)
  fs_kb : sstate -> nat }.                              (* the ghost atom of the block the call frees *)
Definition fs_ok (N : fsite) : Prop :=
  forall E ss ms md L A gs k sp,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  ss_pc ss = PC ->
  call_pre_k B MR (sc_stk S) L A (ms_regs ms) (ms_mem ms) md ->
  sr_get (ss_regs ss) 2 = SOff 0 sp -> spZ (ms_regs ms) = bv_unsigned (ew E 0) + sp ->
  fs_chk N ss gs k = true ->
  exists (a : Args) (mem1 : word -> option byte) (pq : sptr) (n : Z),
    arg_regs (ms_regs ms) (sc_a S a) /\
    (forall x, sc_fp S (HS L A (ms_mem ms) md) a x -> ~ scratch_k B (sc_stk S) (ms_regs ms) x) /\
    sc_pre S (HS L A (ms_mem ms) md) a /\
    mem_ok zsegs E mem1 (fs_mem N ss) /\ wdom (fs_mem N ss) (ss_mem ss) /\
    (forall x, 0 <= x < 2 ^ 64 -> ~ in_wrange E (ss_mem ss) x -> vis_eq (ms_mem ms) mem1 x) /\
    (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs (ms_mem ms) x -> writable_at zsegs mem1 x) /\
    MR L A mem1 md /\
    blk_size (gbx E gs) (fs_kb N ss) = Some n /\ In (pq, n) (user_blocks A) /\
    ptr_addr L pq = bv_unsigned (ew E (fs_kb N ss)) /\
    (forall h' r, sc_ret S (HS L A (ms_mem ms) md) a h' r ->
       hframe (fun _ => False) (rng (ptr_addr L pq) n) (HS L A mem1 md) h' /\ heap_steps [HFree pq n] A (h_A h')) /\
    (forall h' xpc, ~ sc_exit S (HS L A (ms_mem ms) md) a h' xpc).

Variable N : fsite.
Hypothesis NOK : fs_ok N.

(* the regions after the call: the callee's stack area cut out, the freed block's regions dropped *)
Definition f_l1 (ss : sstate) (sp : Z) : list (nat * YP09.region) :=
  List.filter (not_base (fs_kb N ss)) (precall DKEEP sp (sc_stk S) (fs_mem N ss)).
Definition gsiteF_check (ss : sstate) (gs : list (nat * sv)) (ra sp : Z) (k : nat) : bool :=
  (ss_pc ss =? PC) && match ss_resv ss with None => true | Some _ => false end &&
  sv_eqb (sr_get (ss_regs ss) 1) (SLit ra) && call_pre_check_k B (sc_stk S) ss sp &&
  ss_atoms_lt k ss && regs_atoms_lt k (ss_fregs ss) && gs_atoms_lt k gs &&
  keep_check (B_nohw B) DKEEP && ss_atoms_lt k (with_mem ss (fs_mem N ss)) &&
  relayout_ok zsegs (fs_mem N ss) (f_l1 ss sp) && mem_atoms_lt k (map snd (f_l1 ss sp)) &&
  call_frame_check (ss_facts ss) sp (sc_stk S) DKEEP [(errno_addr B, errno_addr B + 4)]
    (drop_gb (fs_kb N ss) (gbL (ss_facts ss) gs)) (map snd (f_l1 ss sp)) &&
  fs_chk N ss gs k.
Definition gsiteF_state (ss : sstate) (ra sp : Z) (k : nat) : sstate :=
  mkSST ra (sr_sets (ss_regs ss) (junk_upd k caller_saved)) (ss_fregs ss) (map snd (f_l1 ss sp)) None (ss_facts ss).
Definition gsiteF_gs (ss : sstate) (gs : list (nat * sv)) : list (nat * sv) := drop_gs (fs_kb N ss) gs.

Theorem gsiteF : forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsiteF_check ss gs ra sp k = true ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsiteF_state ss ra sp k) ms' md' L' A' (gbx E' (gsiteF_gs ss gs)) (k + KSTEP) ->
     (forall hmax Lm Ub, RK hmax Lm Ub A (length gs) -> RK hmax Lm Ub A' (length (gsiteF_gs ss gs))) ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E ss ms md L A gs k ra sp T HI Hck HK.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
unfold gsiteF_check in Hck. repeat rewrite andb_true_iff in Hck.
destruct Hck as ((((((((((((Hpc & Hrv) & Hra) & Hcpk) & Hat) & Hfat) & Hga) & Hkc) & Hat1) & Hrl) & Hma) & Hcf0) & Hns).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hra.
destruct (ss_resv ss) eqn:Hrv'; [discriminate|]. clear Hrv.
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
set (kb := fs_kb N ss) in *. unfold gsiteF_gs in HK. fold kb in HK.
pose proof (call_frame_check_mono _ _ (le_gb_drop kb _ _ (gbL_le E _ gs HG)) _ _ _ _ _ _ Hcf0) as Hcf.
pose proof (st_okF_mkst zsegs E ss ms HS Hrv') as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_to_legacy zsegs E ss ms HS) as HSl.
set (stk := sc_stk S) in *.
destruct (@call_pre_intro_k (fp_of ms) rc B MR stk STK0 E ss ms L A md sp HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpk) as (Hcpre & Hsp & Hsplo).
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
set (gb := gbx E gs) in *.
assert (G1 : getr regs 1%bv = Z_to_bv 64 ra).
{ unfold regs. rewrite (Hregs 1%bv). change (sr_get (ss_regs ss) 1%bv) with (sr_get (ss_regs ss) 1). rewrite Hra. reflexivity. }
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
set (lo := bv_unsigned (ew E 0) + sp - stk). set (hi := bv_unsigned (ew E 0) + sp).
assert (SPE : spZ regs = bv_unsigned (ew E 0) + sp) by exact Hsp.
assert (CALLEE : forall a, lo <= a < hi -> in_wrange E (ss_mem ss) a).
{ intros a Ha. pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as (((((_ & _) & _) & _) & Hst) & _).
  apply existsb_exists in Hst as (r & Hin & Hc). repeat rewrite andb_true_iff in Hc. destruct Hc as ((Hb & H1) & H2).
  apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2.
  apply (frame_wr E0 E _ r (sp - stk) sp a Hin Hb H1 H2). unfold lo, hi in Ha. lia. }
assert (Hsp2 : sr_get (ss_regs ss) 2 = SOff 0 sp).
{ pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as ((((((Hc & _) & _) & _) & _) & _) & _). exact (sv_eqb_eq _ _ Hc). }
destruct (NOK E ss ms md L A gs k sp HI Hpc Hcpre Hsp2 Hsp Hns)
  as (a & mem1 & pq & n & Harg & Hfp & Hpre & HM1 & Hdom & Hv1 & Hw1 & HMR1 & Hbsz & Hpq & Hpqa & Hretv & Hnox).
fold regs mem kb gb in Harg, Hfp, Hpre, Hv1, Hw1, Hretv, Hnox, Hbsz, Hpqa.
set (s := FS (fp_of ms) L A regs mem md).
assert (Hfpre : NativeWorld.FnPc.FnForm.fc_pre (to_fc API S) s a).
{ unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnForm2.abi_pre, s, hs. cbn [s_fx s_L s_A s_regs s_mem s_md].
  split; [split; [exact Hfrm|]; split; [exact Harg | exact Hcpre]|]. split; [exact Hfp | exact Hpre]. }
rewrite Hshape. fold regs mem.
change (mkCfg (mkst regs (Z_to_bv 64 PC) mem (seg_rom zsegs)) md) with (f_entry PC s).
apply (fc_holds_use (to_fc API S) PC s a T SH Hfpre).
2:{ intros s' xpc Hx. exfalso. unfold NativeWorld.FnPc.FnForm2.to_fc, fc_exit, s, hs in Hx. cbn [s_fx s_L s_A s_regs s_mem s_md] in Hx.
    destruct Hx as (_ & h' & _ & Hx). exact (Hnox h' xpc Hx). }
intros [fx' L' A' regs' mem' md'] Hret. unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret, s, hs in Hret.
cbn [s_fx s_L s_A s_regs s_mem s_md] in Hret.
destruct Hret as (Hstd & Hscrw & h' & Hoffs & Hsret).
destruct (Hretv h' _ Hsret) as (Hhf & Hheap).
cbn [heap_steps] in Hheap. destruct Hheap as (tr & A1 & _ & Hcp & HW1 & Hsplit & EA1).
pose proof Hoffs as (_ & EA' & _). cbn [s_A] in EA'. rewrite EA' in EA1. clear EA'. subst A1.
pose proof (hframe_call_post_k stk (rng (ptr_addr L pq) n) (fp_of ms) L A regs mem mem1 md fx' L' A' regs' mem' md' h'
  Hsplo HMR1 Hstd Hscrw Hoffs Hhf) as Hpost.
pose proof Hstd as ((Hfk & Hfz) & _ & _). cbn [s_fx] in Hfk, Hfz.
pose proof Hpost as (HMR' & HW' & HB' & _ & Hstab & Hpres & Hvm & Hfr & Hbk & _).
unfold NativeWorld.FnPc.FnForm.f_at, s. cbn [s_fx s_L s_A s_regs s_mem s_md]. rewrite G1.
pose proof HH as (HH1 & HND & HDA).
assert (Hincl : forall q sz, In (q, sz) (user_blocks A) -> q <> pq -> In (q, sz) (user_blocks A')).
{ destruct Hsplit as (b1 & b2 & Ea & Eb). intros q sz Hq Hqp. rewrite Eb. rewrite Ea in Hq. apply in_app_iff in Hq. apply in_app_iff.
  destruct Hq as [Hq|[Hq|Hq]]; [left; exact Hq | exfalso; apply Hqp; congruence | right; exact Hq]. }
assert (Hkeep : forall q sz, In (q, sz) (user_blocks A) -> q <> pq -> In (q, sz) (user_blocks A') /\ ptr_addr L' q = ptr_addr L q).
{ intros q sz Hq Hne. split; [exact (Hincl q sz Hq Hne) | exact (Hstab q sz Hq (Hincl q sz Hq Hne))]. }
assert (Hblks : forall kb' sz, In (kb', sz) (drop_gb kb gb) ->
  exists q, In (q, sz) (user_blocks A) /\ ptr_addr L q = bv_unsigned (ew E kb') /\ q <> pq).
{ intros kb' sz Hin. unfold drop_gb in Hin. apply filter_In in Hin as [Hin Hne]. cbn [fst] in Hne.
  apply negb_true_iff in Hne. apply Nat.eqb_neq in Hne.
  destruct (HH1 kb' sz Hin) as (_ & _ & q & Hq & Hqa). exists q. split; [exact Hq|]. split; [exact Hqa|].
  intros ->. apply (HDA kb' sz kb n Hin (blk_size_In _ _ _ Hbsz) Hne). rewrite <- Hqa, <- Hpqa. reflexivity. }
assert (HEX : forall x, rng (ptr_addr L pq) n x -> 0 <= x < alloc_ceiling /\ ~ in_img B x).
{ intros x Hx. unfold rng in Hx.
  destruct (mr_blocks B MR LAWS L A mem md pq n (x - ptr_addr L pq) HMR Hpq ltac:(lia)) as (_ & H1 & H2 & _). split; [lia|].
  replace x with (ptr_addr L pq + (x - ptr_addr L pq)) by lia. apply (ax_blocks_img AX L A mem md pq n _ HMR Hpq). lia. }
(* the state with the footprint writes, then the kit's call lemma *)
rewrite Hshape in HSl. fold regs mem in HSl.
assert (HS1 : @st_ok zsegs (fp_of ms) E (with_mem ss (fs_mem N ss)) (@mkst (fp_of ms) regs (Z_to_bv 64 PC) mem1 (seg_rom zsegs))).
{ destruct HSl as (S1 & S2 & S3 & S4 & S5 & S6 & S7 & _ & S9).
  split; [exact S1|]. split; [exact S2|]. split; [exact S3|]. split; [exact S4|]. split; [exact S5|]. split; [exact S6|].
  split; [exact S7|]. split; [exact HM1 | exact S9]. }
pose proof (@st_ok_after_call_k (fp_of ms) rc B MR LAWS AX stk k E (with_mem ss (fs_mem N ss)) regs (Z_to_bv 64 PC) mem1 md
  (rng (ptr_addr L pq) n) L A L' A' regs' mem' md' sp ra DKEEP (drop_gb kb gb) (f_l1 ss sp)
  HS1 HSA Hat1 HMR1 Hpost Hkc ltac:(lia) Hsp Hsplo HEX
  ltac:(intros n0 sz Hn0; destruct (Hblks n0 sz Hn0) as (q & Hq & Hqa & Hqp); exists q; split; [exact Hq|]; split; [exact (Hincl q sz Hq Hqp) | exact Hqa])
  Hrl Hma Hcf Hra) as HSP.
rewrite G1 in HSP.
set (E' := havoc E k (map (getr regs') caller_saved)) in *.
assert (HA : env_agree k E E') by apply env_agree_havoc.
destruct HSP as (_ & _ & _ & _ & _ & _ & Hregs' & HM2 & HG2).
cbn [ms_regs ms_mem mkst ss_regs ss_mem ss_facts with_mem] in Hregs', HM2, HG2.
assert (Hlen : length (drop_gs kb gs) = pred (length gs)).
{ apply NativeWorld.Exp.DrvFSound.length_drop_gsF.
  - rewrite <- (map_fst_gbx E gs). exact HND.
  - rewrite <- (map_fst_gbx E gs). fold gb. apply (in_map fst _ (kb, n)). exact (blk_size_In _ _ _ Hbsz). }
apply (HK E' (@mkst fx' regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs)) md' L' A' HA).
2:{ intros hmax Lm Ub HRK. rewrite Hlen. exact (RK_free hmax Lm Ub A (length gs) pq n tr tt A' HRK Hpq Hcp HW1 Hsplit). }
(* the relation to the harness entry: the footprint writes, then the call *)
assert (HRel1 : RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E (ss_mem ss) mem1 md L A gb k).
{ apply (rel_wrL_v API AX E0 mem0 md0 L0 A0 gb0 STK E E (ss_mem ss) (ss_mem ss) mem mem1 md L A gb k k HRel HMR HH (env_agree_refl k E) (le_n k)).
  - intros x Hx Hnw _. exact (Hv1 x Hx Hnw).
  - intros x Hx. left. exact Hx.
  - intros x Hx _ _ Hwm. exact (Hw1 x Hx Hwm). }
assert (HH1m : HeapInv E L A gb k) by exact HH.
assert (HRel2 : RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E' (map snd (f_l1 ss sp)) mem' md' L' A' (drop_gb kb gb) (k + KSTEP)).
{ apply (rel_dropL E E' (ss_mem ss) (map snd (f_l1 ss sp)) mem1 mem' md md' L L' A A' gb k (k + KSTEP) kb pq n lo hi
    HRel1 HH1m HMR1 HA (Nat.le_add_r k KSTEP) Hbsz Hpq Hpqa Hvm Hkeep).
  - intros q sz i Hq Hne Hi. exact (Hbk q sz i Hq (Hincl q sz Hq Hne) Hi).
  - exact CALLEE.
  - intros x Hx Hns0 Hne.
    destruct (Hfr x) as [F1 F2].
    + destruct Hx as [Hx|(Hx & _)]; [left; exact Hx | right; exact Hx].
    + intros Ho. destruct Hx as [Hx|(Hx & Hst & Hctx)].
      * pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR1 Ho). lia.
      * destruct Ho as [Ho|Ho]; [exact (Hctx (ax_img AX L A mem1 md x HMR1 Hx Ho)) | exact (Hst Ho)].
    + intros Ho. destruct Hx as [Hx|(Hx & Hst & Hctx)].
      * pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR' Ho). lia.
      * destruct Ho as [Ho|Ho]; [exact (Hctx (ax_img AX L' A' mem' md' x HMR' Hx Ho)) | exact (Hst Ho)].
    + unfold scratch_k. rewrite SPE. intros [Hs|Hs]; [exact (Hns0 Hs) | exact (Hne Hs)].
    + intros He. destruct (HEX x He) as (Hlow & Hni). destruct Hx as [Hx|(Hx & _)]; [lia | exact (Hni Hx)].
    + split; [exact F1 | exact F2].
  - intros x Hx. apply Hscrw. unfold scratch_k. rewrite SPE. exact Hx.
  - intros x Hx. apply (in_wrange_dom E (fs_mem N ss)); [exact Hdom|].
    apply (in_wrange_dom E (map snd (precall DKEEP sp stk (fs_mem N ss)))); [apply wdom_skel, precall_skel|].
    apply (in_wrange_dom E (map snd (f_l1 ss sp))); [apply filter_snd_dom|].
    exact (in_wrange_agree k E E' _ x HA Hma Hx). }
assert (HCN' : (length (user_blocks A') <= length (user_blocks A0) + length (drop_gb kb gb))%nat).
{ unfold gb. rewrite <- gbx_drop, length_gbx, Hlen. unfold gb in HCN. rewrite length_gbx in HCN.
  destruct Hsplit as (b1 & b2 & Hb1 & Hb2). rewrite Hb2. rewrite Hb1 in HCN. rewrite length_app in *. cbn [length] in *. lia. }
rewrite gbx_drop, (gbx_agree k E E' gs HA Hga). fold gb.
split; [split|].
- split.
  { unfold st_okF, gsiteF_state; cbn [ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts ms_fregs ms_pc_val ms_svc_pending ms_resv
      ms_fcsr ms_rom ms_regs ms_mem mkst resv_denot].
    split.
    { intros r. rewrite Hfz. exact (fregs_ok_agree k E E' _ _ HA Hfat (st_okF_fregs_ok zsegs E ss ms HS) r). }
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfk|].
    split; [reflexivity|]. split; [exact Hregs'|]. split; [exact HM2 | exact HG2]. }
  split; [exact (stack_anchored_agree_ss k E E' ss HA Hat HSA)|]. split; [exact HMR'|].
  split; [exact HW'|]. split; [exact HB'|].
  exact (HI_free E E' L L' A A' gb k (k + KSTEP) kb n pq HH HA Hbsz Hpqa Hkeep ltac:(lia)).
- exact (free_keeps_init_done (Some pq) A tr tt A' Hid (cpath_yields _ _ _ Hcp)).
- split; [exact HRel2|]. split; [exact (savok_agreeW E0 E E' k HSV HA HKL)|]. split; [lia|]. exact HCN'.
Qed.
End rule.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
