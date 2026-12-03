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
Require NativeWorld.FnPc.CLang.
Require NativeWorld.FnPc.FgDefs.
Require NativeWorld.FnPc.FgSound.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnOwn.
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
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation hrange := (@NativeWorld.FnPc.FnForm2.hrange native_image_ctx) (only parsing).
Local Notation hsame := (@NativeWorld.FnPc.FnForm2.hsame native_image_ctx) (only parsing).
Local Notation hsame_others := (@NativeWorld.FnPc.FnOwn.hsame_others native_image_ctx) (only parsing).
Local Notation hsame_own_same := (@NativeWorld.FnPc.FnOwn.hsame_own_same native_image_ctx) (only parsing).
Local Notation hvalid := (@NativeWorld.FnPc.CLang.hvalid native_image_ctx) (only parsing).
Local Notation lxor_ones_mod := (@NativeWorld.Lib.Reusable.YN0d.lxor_ones_mod native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation others_same := (@NativeWorld.FnPc.FnOwn.others_same native_image_ctx) (only parsing).
Local Notation own_post := (@NativeWorld.FnPc.FnOwn.own_post native_image_ctx) (only parsing).
Local Notation rd := (@NativeWorld.FnPc.CLang.rd native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FgDefs FgSound CLang FnOwn.
(* FgLib (2026-11-13, fn-gen job): lemmas the generated function proofs use to discharge the two contract-side
   obligations of FgSound.fg_sound (FgEntry, FgLeaf).  Nothing here is about the code:
     svz / svz_sound      a symbolic value as an integer expression (the kit's zalu64/zalu32/zmd64/zmd32/zext_low
                          soundness lemmas, composed);
     bt_z / acond_z       a branch condition over integers;
     chunk_of_rd          an entry read rd/rds of the contract gives a chunk of the head;
     valN_at / rd_of_val  a chunk of a leaf gives the contract's rd/rds at return;
     hsame_of_frame       the run's frame gives hsame for a footprint that covers the head's write ranges. *)

(* ---------- symbolic values as integers ---------- *)
Fixpoint svz_ok (v : sv) : bool :=
  match v with
  | SLit _ | SOff _ _ => true
  | SAlu _ a b | SAluw _ a b | SMd _ a b | SMdw _ a b => svz_ok a && svz_ok b
  | SExt _ _ a => svz_ok a
  | _ => false
  end.
Fixpoint svz (A : nat -> Z) (v : sv) : Z :=
  match v with
  | SLit z => zcanon z
  | SOff n z => zcanon (A n + z)
  | SAlu op a b => zalu64 op (svz A a) (svz A b)
  | SAluw op a b => zalu32 op (svz A a) (svz A b)
  | SMd op a b => zmd64 op (svz A a) (svz A b)
  | SMdw op a b => zmd32 op (svz A a) (svz A b)
  | SExt sg w a => zext_low sg w (svz A a)
  | _ => 0
  end.
Lemma svz_sound : forall E A v, svz_ok v = true -> (forall n, A n = bv_unsigned (ew E n)) ->
  sv_denot E v = Z_to_bv 64 (svz A v).
Proof.
intros E A v Hok HA. induction v; cbn [svz_ok] in Hok; try discriminate Hok; try (apply andb_prop in Hok as [H1 H2]);
cbn [sv_denot svz].
- rewrite Z_to_bv64_canon. reflexivity.
- rewrite Z_to_bv64_canon, HA. reflexivity.
- rewrite IHv1, IHv2 by assumption. apply zalu64_sound.
- rewrite IHv1, IHv2 by assumption. apply zalu32_sound.
- rewrite IHv1, IHv2 by assumption. apply zmd64_sound.
- rewrite IHv1, IHv2 by assumption. apply zmd32_sound.
- rewrite IHv by assumption. apply zext_low_sound.
Qed.
Lemma svz_range : forall A v, svz_ok v = true -> 0 <= svz A v < 2 ^ 64.
Proof.
intros A v Hok. destruct v; cbn [svz_ok] in Hok; try discriminate Hok; cbn [svz];
first [ apply zcanon_range | unfold zalu64, zalu32, zmd64, zmd32, zext_low; apply zcanon_range ].
Qed.
Lemma svz_unsigned : forall E A v, svz_ok v = true -> (forall n, A n = bv_unsigned (ew E n)) ->
  bv_unsigned (sv_denot E v) = svz A v.
Proof. intros E A v Hok HA. rewrite (svz_sound E A v Hok HA). apply u64_id. exact (svz_range A v Hok). Qed.

(* ---------- branch conditions over integers ---------- *)
Definition bt_z (c : branch_cond) (x y : Z) : bool :=
  match c with
  | BC_EQ => zcanon x =? zcanon y
  | BC_NE => negb (zcanon x =? zcanon y)
  | BC_LT => bv_swrap 64 (zcanon x) <? bv_swrap 64 (zcanon y)
  | BC_GE => negb (bv_swrap 64 (zcanon x) <? bv_swrap 64 (zcanon y))
  | BC_LTU => zcanon x <? zcanon y
  | BC_GEU => negb (zcanon x <? zcanon y)
  end.
Lemma bv_eqb_lit : forall x y, bv_eqb (Z_to_bv 64 x) (Z_to_bv 64 y) = (zcanon x =? zcanon y).
Proof.
intros x y. destruct (bv_eqb _ _) eqn:H; symmetry.
- apply bv_eqb_eq in H. apply Z.eqb_eq. rewrite <- !unsigned_lit, H. reflexivity.
- apply Z.eqb_neq. intros Hc. rewrite <- !unsigned_lit in Hc.
  assert (Z_to_bv 64 x = Z_to_bv 64 y) as Hxy by (apply bv_eq; exact Hc).
  apply (proj2 (bv_eqb_eq _ _)) in Hxy. congruence.
Qed.
Lemma bt_z_ok : forall c x y, branch_taken c (Z_to_bv 64 x) (Z_to_bv 64 y) = bt_z c x y.
Proof.
intros [] x y; cbn [branch_taken bt_z]; rewrite ?bv_eqb_lit; unfold bv_lts, bv_ltu; rewrite ?signed_lit, ?unsigned_lit; reflexivity.
Qed.
Lemma acond_z : forall E A c a b, svz_ok a = true -> svz_ok b = true -> (forall n, A n = bv_unsigned (ew E n)) ->
  (acond_ok E (mkAC c a b) <-> bt_z c (svz A a) (svz A b) = true).
Proof.
intros E A c a b Ha Hb HA. unfold acond_ok. cbn [ac_c ac_a ac_b].
rewrite (svz_sound E A a Ha HA), (svz_sound E A b Hb HA), bt_z_ok. tauto.
Qed.

(* ---------- the environment of a head ---------- *)
Lemma fgE_reg : forall s xs (n : nat), (n < 32)%nat ->
  bv_unsigned (ew (fg_E s xs) n) = bv_unsigned (getr (s_regs s) (Z_to_bv 5 (Z.of_nat n))).
Proof. intros s xs n Hn. unfold fg_E. rewrite h_ew_r by exact Hn. reflexivity. Qed.
Lemma fgE_x : forall s xs (i : nat), ew (fg_E s xs) (200 + i) = xs i.
Proof. intros s xs i. unfold fg_E. apply h_ew_x. Qed.
Lemma arg_val : forall regs l (i : nat) v, arg_regs regs l -> nth_error l i = Some v -> (i < 8)%nat ->
  bv_unsigned (getr regs (Z_to_bv 5 (Z.of_nat (10 + i)))) = zcanon v.
Proof.
intros regs l i v H Hn Hi. rewrite Nat2Z.inj_add. change (Z.of_nat 10) with 10. rewrite (H i v Hn Hi). apply unsigned_lit.
Qed.

(* ---------- bytes and reads ---------- *)
Lemma bits_mod_byte : forall u m1 m2 k, 0 <= k -> 8 * k + 8 <= m1 -> 8 * k + 8 <= m2 ->
  (Z.shiftr (u mod 2 ^ m1) (8 * k)) mod 2 ^ 8 = (Z.shiftr (u mod 2 ^ m2) (8 * k)) mod 2 ^ 8.
Proof.
intros u m1 m2 k Hk H1 H2. apply Z.bits_inj'. intros j Hj.
destruct (Z.lt_ge_cases j 8) as [Hj8|Hj8].
- rewrite !Z.mod_pow2_bits_low by lia. rewrite !Z.shiftr_spec by lia. rewrite !Z.mod_pow2_bits_low by lia. reflexivity.
- rewrite !Z.mod_pow2_bits_high by lia. reflexivity.
Qed.
Lemma byte_le : forall (w : word) n i, 0 <= i < n -> n <= 8 ->
  byte_of_word w i = Z_to_bv 8 (le_byte (bv_unsigned w mod 2 ^ (8 * n)) (Z.to_nat n) (Z.to_nat i)).
Proof.
intros w n i Hi Hn. unfold byte_of_word, le_byte. apply bv_eq. rewrite !Z_to_bv_unsigned. unfold bv_wrap.
change (bv_modulus 8) with (2 ^ 8). rewrite !Z2Nat.id by lia. rewrite Z.mod_mod by lia.
change 256 with (2 ^ 8). rewrite Z.mod_mod by lia.
pose proof (bv_unsigned_in_range 64 w) as Hw. change (bv_modulus 64) with (2 ^ 64) in Hw.
rewrite <- (Z.mod_small (bv_unsigned w) (2 ^ 64)) at 1 by lia.
apply bits_mod_byte; lia.
Qed.
Lemma rd_of_bytes : forall h n a (w : word), 0 < n <= 8 ->
  (forall i, 0 <= i < n -> mbyte zsegs (h_mem h) (a + i) = Some (byte_of_word w i)) ->
  rd h n a (bv_unsigned w mod 2 ^ (8 * n)).
Proof.
intros h n a w Hn H. split; [apply Z.mod_pos_bound; lia|].
intros k Hk. rewrite H by lia. f_equal. rewrite (byte_le w n (Z.of_nat k)) by lia. rewrite Nat2Z.id. reflexivity.
Qed.
Lemma bytes_of_rd : forall h n a u (w : word), 0 < n <= 8 -> rd h n a u -> bv_unsigned w mod 2 ^ (8 * n) = u ->
  forall i, 0 <= i < n -> mbyte zsegs (h_mem h) (a + i) = Some (byte_of_word w i).
Proof.
intros h n a u w Hn (_ & H) Hu i Hi. replace i with (Z.of_nat (Z.to_nat i)) at 1 by lia.
rewrite H by lia. f_equal. rewrite (byte_le w n i) by lia. rewrite Hu. reflexivity.
Qed.
Lemma chunk_of_rd : forall E h base off n u t, 0 < n <= 8 -> rd h n (base + off) u ->
  bv_unsigned (sv_denot E t) mod 2 ^ (8 * n) = u -> chunk_ok zsegs E (h_mem h) base (mkChunk off (CVal (Z.to_N n) t)).
Proof.
intros E h base off n u t Hn Hr Hu i Hi. unfold c_len in Hi. cbn [c_val cv_len] in Hi. rewrite Z2N.id in Hi by lia.
exists (byte_of_word (sv_denot E t) i). split; [reflexivity|]. cbn [c_off].
exact (bytes_of_rd h n (base + off) u _ Hn Hr Hu i Hi).
Qed.
(* the signed view: the generated let is the sign-extended value; its low bytes are the read's *)
Lemma sgn_mod : forall n u, 0 < n -> 0 <= u < 2 ^ n -> sgn n u mod 2 ^ n = u.
Proof.
intros n u Hn Hu. unfold sgn. destruct (u <? 2 ^ (n - 1)) eqn:H.
- apply Z.mod_small. lia.
- replace (u - 2 ^ n) with (u + (-1) * 2 ^ n) by ring. rewrite Z.mod_add by lia. apply Z.mod_small. lia.
Qed.
Lemma lit_mod_small : forall v n, 0 < n <= 64 -> 0 <= v < 2 ^ n -> bv_unsigned (Z_to_bv 64 v) mod 2 ^ n = v.
Proof.
intros v n Hn Hv. rewrite unsigned_lit. unfold zcanon, M64. rewrite (Z.mod_small v (2 ^ 64)).
- apply Z.mod_small. lia.
- split; [lia|]. apply (Z.lt_le_trans _ (2 ^ n)); [lia|]. apply Z.pow_le_mono_r; lia.
Qed.
Lemma lit_mod_sgn : forall u n, 0 < n <= 64 -> 0 <= u < 2 ^ n -> bv_unsigned (Z_to_bv 64 (sgn n u)) mod 2 ^ n = u.
Proof.
intros u n Hn Hu. rewrite unsigned_lit. unfold zcanon, M64.
assert (Hd : 2 ^ n * 2 ^ (64 - n) = 2 ^ 64) by (rewrite <- Z.pow_add_r by lia; f_equal; lia).
rewrite <- Hd. rewrite Z.rem_mul_r by lia.
rewrite Z.mul_comm. rewrite Z_mod_plus_full. rewrite Z.mod_mod by lia. apply sgn_mod; lia.
Qed.

(* ---------- the memory of a leaf ---------- *)
Definition cv_at (o n : Z) (c : chunk) : option sv :=
  if c_off c =? o then
    match c_val c with
    | CVal w v => if Z.of_N w =? n then Some v else None
    | CZero l => if l =? n then Some (SLit 0) else None
    | _ => None
    end
  else None.
Fixpoint chunk_find (o n : Z) (cs : list chunk) : option sv :=
  match cs with [] => None | c :: cs' => match cv_at o n c with Some v => Some v | None => chunk_find o n cs' end end.
Fixpoint valN_at (rs : smem) (b : option nat) (o n : Z) : option sv :=
  match rs with
  | [] => None
  | r :: rs' => if obase_eqb (r_base r) b then
                  match chunk_find o n (r_chunks r) with Some v => Some v | None => valN_at rs' b o n end
                else valN_at rs' b o n
  end.
Lemma chunk_find_sound : forall E m base o n v cs, Forall (chunk_ok zsegs E m base) cs -> chunk_find o n cs = Some v ->
  forall i, 0 <= i < n -> mbyte zsegs m (base + o + i) = Some (byte_of_word (sv_denot E v) i).
Proof.
intros E m base o n v cs. induction cs as [|c cs IH]; intros Hf Hc i Hi; [discriminate Hc|].
inversion Hf as [|? ? Hc1 Hcs]; subst. cbn [chunk_find] in Hc.
destruct (cv_at o n c) as [v1|] eqn:Hv; [|exact (IH Hcs Hc i Hi)]. injection Hc as <-.
unfold cv_at in Hv. destruct (c_off c =? o) eqn:Ho; [|discriminate Hv]. apply Z.eqb_eq in Ho.
destruct (c_val c) as [w v0 | l | l | d s l] eqn:Hcv; try discriminate Hv.
- destruct (Z.of_N w =? n) eqn:Hw; [|discriminate Hv]. apply Z.eqb_eq in Hw. injection Hv as <-.
  destruct (Hc1 i) as (b & Hb1 & Hb2); [unfold c_len; rewrite Hcv; cbn [cv_len]; lia|].
  rewrite Hcv in Hb1. cbn [cbyte] in Hb1. injection Hb1 as <-. rewrite Ho in Hb2. exact Hb2.
- destruct (l =? n) eqn:Hl; [|discriminate Hv]. apply Z.eqb_eq in Hl. injection Hv as <-.
  destruct (Hc1 i) as (b & Hb1 & Hb2); [unfold c_len; rewrite Hcv; cbn [cv_len]; lia|].
  rewrite Hcv in Hb1. cbn [cbyte] in Hb1. injection Hb1 as <-. rewrite Ho in Hb2. rewrite Hb2.
  f_equal. unfold byte_of_word. cbn [sv_denot]. rewrite unsigned_lit. change (zcanon 0) with 0. rewrite Z.shiftr_0_l. reflexivity.
Qed.
Lemma valN_at_sound : forall E m rs b o n v, mem_ok zsegs E m rs -> valN_at rs b o n = Some v ->
  forall i, 0 <= i < n -> mbyte zsegs m (base_val E b + o + i) = Some (byte_of_word (sv_denot E v) i).
Proof.
intros E m rs b o n v HM. induction rs as [|r rs IH]; intros Hv i Hi; [discriminate Hv|].
assert (HM' : mem_ok zsegs E m rs).
{ destruct HM as (Hw & Hf & Hd). split; [cbn [regions_wf] in Hw; apply andb_prop in Hw; tauto|].
  split; [inversion Hf; assumption | destruct Hd; assumption]. }
cbn [valN_at] in Hv. destruct (obase_eqb (r_base r) b) eqn:Hb; [|exact (IH HM' Hv i Hi)].
destruct (chunk_find o n (r_chunks r)) as [v1|] eqn:Hc; [|exact (IH HM' Hv i Hi)]. injection Hv as <-.
apply obase_eqb_eq in Hb. destruct (mem_ok_region zsegs E m (r :: rs) r HM (or_introl eq_refl)) as (_ & _ & _ & Hch).
rewrite <- Hb. exact (chunk_find_sound E m _ o n v1 _ Hch Hc i Hi).
Qed.

(* ---------- the heap view at return ---------- *)
Lemma hmem_eq : forall stk regs m0 m1 x, ~ (spZ regs - stk <= bv_unsigned x < spZ regs) -> hmem stk regs m0 m1 x = m1 x.
Proof.
intros stk regs m0 m1 x H. unfold hmem. destruct ((spZ regs - stk <=? bv_unsigned x) && (bv_unsigned x <? spZ regs)) eqn:Hb; [|reflexivity].
apply andb_prop in Hb as [B1 B2]. apply Z.leb_le in B1. apply Z.ltb_lt in B2. exfalso. lia.
Qed.
Lemma hmem0_mbyte : forall regs m0 m1 a, mbyte zsegs (hmem 0 regs m0 m1) a = mbyte zsegs m1 a.
Proof. intros regs m0 m1 a. apply mem_eq_at. apply hmem_eq. lia. Qed.
Lemma hsame_of_frame : forall E M (fp : Z -> Prop) L A (mem m1 : word -> option byte) md stk regs,
  frame_of E M mem m1 ->
  (forall a, 0 <= a < 2 ^ 64 -> in_wrange E M a -> ~ (spZ regs - stk <= a < spZ regs) -> fp a) ->
  hsame fp (HS L A mem md) (HS L A (hmem stk regs mem m1) md).
Proof.
intros E M fp L A mem m1 md stk regs Hfr Hfp. unfold NativeWorld.FnPc.FnForm2.hsame. cbn [h_L h_A h_md h_mem].
split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
intros a Ha Hn. apply mem_eq_at. unfold hmem. rewrite u64_id by exact Ha.
destruct ((spZ regs - stk <=? a) && (a <? spZ regs)) eqn:Hb; [reflexivity|].
apply Hfr. rewrite u64_id by exact Ha. intros Hw. apply Hn. apply (Hfp a Ha Hw).
intros (B1 & B2). apply Z.leb_le in B1. apply Z.ltb_lt in B2. rewrite B1, B2 in Hb. discriminate Hb.
Qed.
(* the standard tail of every generated return case with no heap change *)
Lemma same_tail : forall (fp : Z -> Prop) h h', hsame fp h h' ->
  hsame fp h h' /\ own_post OSame [] fp h h' /\ others_same [] fp h h' /\ vm_only (h_md h) (h_md h').
Proof.
intros fp h h' H. split; [exact H|]. split; [apply hsame_own_same; [exact H | intros x []]|].
split; [exact (hsame_others fp h h' H)|]. destruct H as (_ & _ & E & _). rewrite E. apply vm_only_refl.
Qed.
Lemma located_of_hvalid {rc : RunCeil} : forall h p n, hvalid h p n -> hrange h p n. Proof. intros h p n [H _]. exact H. Qed.
Ltac forall_split := lazymatch goal with
  | |- Forall _ [] => apply Forall_nil
  | |- Forall _ (_ :: _) => apply Forall_cons; [|forall_split]
  end.
Lemma env_arg_z : forall s xs l (i : nat) v, arg_regs (s_regs s) l -> nth_error l i = Some v -> (i < 8)%nat ->
  bv_unsigned (ew (fg_E s xs) (10 + i)) = zcanon v.
Proof. intros s xs l i v H Hn Hi. rewrite fgE_reg by lia. exact (arg_val _ l i v H Hn Hi). Qed.
Lemma env_arg : forall s xs l (i : nat) v, arg_regs (s_regs s) l -> nth_error l i = Some v -> (i < 8)%nat -> 0 <= v < 2 ^ 64 ->
  bv_unsigned (ew (fg_E s xs) (10 + i)) = v.
Proof. intros s xs l i v H Hn Hi Hv. rewrite (env_arg_z s xs l i v H Hn Hi). apply zcanon_small. exact Hv. Qed.
(* integer goals from the symbolic values: unfold the kit's canonical forms, split the comparisons, then lia *)
Ltac zdestr1 c := let H := fresh "Hc" in destruct c eqn:H;
       [ first [apply Z.ltb_lt in H | apply Z.eqb_eq in H | apply Z.leb_le in H | idtac]
       | first [apply Z.ltb_ge in H | apply Z.eqb_neq in H | apply Z.leb_gt in H | idtac] ].
Ltac zdestr := repeat match goal with
  | |- context [if ?c then _ else _] => zdestr1 c
  | H : context [if ?c then _ else _] |- _ => zdestr1 c
  end.
Ltac zunf := unfold zalu64, zalu32, zmd64, zmd32, zext_low in *; unfold zalu_raw, zmd_raw in *; cbv beta iota zeta in *;
  unfold zcanon, M64, sgn, bv_swrap, bv_wrap, bv_half_modulus, bv_modulus, zu32 in *; cbv beta iota in *; cbn [Z.of_N] in *.
Ltac zarith := zunf; zdestr; lia.

(* ---------- tactics for the generated proofs ---------- *)
(* closed integer subterms evaluated *)
Ltac zlit x := lazymatch x with Zpos _ => idtac | Z0 => idtac | Zneg _ => idtac end.
Ltac zev1 t := match t with
  | context [Z.land ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.land a b) in change (Z.land a b) with v in *
  | context [Z.lor ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.lor a b) in change (Z.lor a b) with v in *
  | context [Z.lxor ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.lxor a b) in change (Z.lxor a b) with v in *
  | context [Z.shiftr ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.shiftr a b) in change (Z.shiftr a b) with v in *
  | context [Z.shiftl ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.shiftl a b) in change (Z.shiftl a b) with v in *
  | context [?a mod ?b] => zlit a; zlit b; let v := eval vm_compute in (a mod b) in change (a mod b) with v in *
  | context [2 ^ ?b] => zlit b; let v := eval vm_compute in (2 ^ b) in change (2 ^ b) with v in *
  | context [?a * ?b] => zlit a; zlit b; let v := eval vm_compute in (a * b) in change (a * b) with v in *
  | context [?a - ?b] => zlit a; zlit b; let v := eval vm_compute in (a - b) in change (a - b) with v in *
  | context [?a + ?b] => zlit a; zlit b; let v := eval vm_compute in (a + b) in change (a + b) with v in *
  | context [?a / ?b] => zlit a; zlit b; let v := eval vm_compute in (a / b) in change (a / b) with v in *
  end.
Ltac zeval := repeat match goal with |- ?g => zev1 g | H : ?t |- _ => zev1 t end.
Lemma land_mask : forall a k m, 0 <= k -> m = 2 ^ k - 1 -> Z.land a m = a mod 2 ^ k.
Proof. intros a k m Hk ->. rewrite <- Z.land_ones by exact Hk. f_equal. unfold Z.ones. rewrite Z.shiftl_1_l. lia. Qed.
Lemma lxor_ones64 : forall a, (Z.lxor (a mod 18446744073709551616) 18446744073709551615) mod 18446744073709551616 =
  18446744073709551615 - a mod 18446744073709551616.
Proof.
intros a. change 18446744073709551616 with (2 ^ 64). change 18446744073709551615 with (Z.ones 64).
rewrite NativeWorld.Lib.Reusable.YN0d.lxor_ones_mod by (apply Z.mod_pos_bound; lia). unfold Z.ones. rewrite Z.shiftl_1_l. lia.
Qed.
Lemma lxor_m1 : forall a, Z.lxor a (-1) = - a - 1.
Proof. intros a. rewrite Z.lxor_m1_r. apply Z.lnot_eq_pred_opp. Qed.
(* bit operations with a constant right operand turned into arithmetic *)
Ltac zb1 t := match t with
  | context [(Z.lxor (?a mod 18446744073709551616) 18446744073709551615) mod 18446744073709551616] => rewrite (lxor_ones64 a) in *
  | context [Z.lxor ?a (-1)] => rewrite (lxor_m1 a) in *
  | context [Z.land ?a ?m] => zlit m;
      first [ rewrite (land_mask a 1 m) in * by (lia || reflexivity) | rewrite (land_mask a 8 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 16 m) in * by (lia || reflexivity) | rewrite (land_mask a 32 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 63 m) in * by (lia || reflexivity) | rewrite (land_mask a 64 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 6 m) in * by (lia || reflexivity) | rewrite (land_mask a 5 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 2 m) in * by (lia || reflexivity) | rewrite (land_mask a 4 m) in * by (lia || reflexivity) ]
  | context [Z.shiftr ?a ?k] => zlit k; rewrite (Z.shiftr_div_pow2 a k) in * by lia
  | context [Z.shiftl ?a ?k] => zlit k; rewrite (Z.shiftl_mul_pow2 a k) in * by lia
  end.
Ltac zbits := repeat match goal with |- ?g => zb1 g | H : ?t |- _ => zb1 t end.
Ltac zarith2 := zunf; zeval; zbits; zeval; zdestr; lia.

(* ---------- lemmas in the shape the generated proofs use ---------- *)
Lemma region_okG : forall E h b lo hi wlo whi cs p, p = base_val E b + lo -> hrange h p (hi - lo) -> lo <= wlo -> whi <= hi ->
  Forall (chunk_ok zsegs E (h_mem h) (base_val E b)) cs -> region_ok zsegs E (h_mem h) (YP09.mkRegion b lo hi wlo whi cs).
Proof.
intros E h b lo hi wlo whi cs p Hp (H0 & H1 & Hw) Hl Hh Hc. unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks].
split; [lia|]. split; [lia|]. split; [|exact Hc].
intros o Ho. replace (base_val E b + o) with (p + (o - lo)) by lia. apply (proj1 (Hw (o - lo) ltac:(lia))).
Qed.
Lemma region_okB : forall E h b lo hi cs, 0 <= base_val E b + lo -> base_val E b + hi <= 2 ^ 64 ->
  Forall (chunk_ok zsegs E (h_mem h) (base_val E b)) cs -> region_ok zsegs E (h_mem h) (YP09.mkRegion b lo hi lo lo cs).
Proof.
intros E h b lo hi cs H0 H1 Hc. unfold region_ok. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks].
split; [lia|]. split; [lia|]. split; [intros o Ho; lia | exact Hc].
Qed.
Lemma chunk_atom : forall E h base off n u (k : nat) v a, 0 < n <= 8 -> rd h n a u -> a = base + off ->
  ew E (200 + k) = Z_to_bv 64 v -> v mod 2 ^ (8 * n) = u ->
  chunk_ok zsegs E (h_mem h) base (mkChunk off (CVal (Z.to_N n) (SOff (200 + k) 0))).
Proof.
intros E h base off n u k v a Hn Hr Ha Hx Hv. subst a. apply (chunk_of_rd E h base off n u); [exact Hn | exact Hr|].
cbn [sv_denot]. rewrite Hx, Z.add_0_r, Z_to_bv_bv_unsigned. rewrite unsigned_lit. unfold zcanon, M64.
assert (Hd : 2 ^ (8 * n) * 2 ^ (64 - 8 * n) = 2 ^ 64) by (rewrite <- Z.pow_add_r by lia; f_equal; lia).
rewrite <- Hd. rewrite Z.rem_mul_r by lia. rewrite (Z.mul_comm (2 ^ (8 * n)) _). rewrite Z_mod_plus_full. rewrite Z.mod_mod by lia. exact Hv.
Qed.
Lemma rd_mod : forall h n a u, rd h n a u -> u mod 2 ^ (8 * n) = u.
Proof. intros h n a u (Hu & _). apply Z.mod_small. exact Hu. Qed.
Lemma rds_mod : forall h n a u, 0 < n -> rd h n a u -> sgn (8 * n) u mod 2 ^ (8 * n) = u.
Proof. intros h n a u Hn (Hu & _). apply sgn_mod; [lia | exact Hu]. Qed.
Lemma hrange_notowned : forall h p n x, hrange h p n -> p <= x < p + n -> ~ owned B (h_L h) (h_A h) x.
Proof. intros h p n x (_ & _ & H) Hx. replace x with (p + (x - p)) by lia. apply (proj2 (H (x - p) ltac:(lia))). Qed.
Definition bt_p (c : branch_cond) (x y : Z) : Prop :=
  match c with
  | BC_EQ => zcanon x = zcanon y
  | BC_NE => zcanon x <> zcanon y
  | BC_LT => bv_swrap 64 (zcanon x) < bv_swrap 64 (zcanon y)
  | BC_GE => bv_swrap 64 (zcanon y) <= bv_swrap 64 (zcanon x)
  | BC_LTU => zcanon x < zcanon y
  | BC_GEU => zcanon y <= zcanon x
  end.
Lemma bt_z_prop : forall c x y, bt_z c x y = true <-> bt_p c x y.
Proof.
intros [] x y; cbn [bt_z bt_p];
first [ apply Z.eqb_eq | rewrite negb_true_iff; apply Z.eqb_neq | apply Z.ltb_lt | rewrite negb_true_iff; rewrite Z.ltb_ge; tauto ].
Qed.
Lemma acond_p : forall E c a b, svz_ok a = true -> svz_ok b = true ->
  (acond_ok E (mkAC c a b) <-> bt_p c (svz (fun n => bv_unsigned (ew E n)) a) (svz (fun n => bv_unsigned (ew E n)) b)).
Proof. intros E c a b Ha Hb. rewrite (acond_z E (fun n => bv_unsigned (ew E n)) c a b Ha Hb (fun n => eq_refl)). apply bt_z_prop. Qed.
Lemma ret_val : forall E s1 ms1 t, st_okF zsegs E s1 ms1 -> sr_get (ss_regs s1) 10%bv = t -> svz_ok t = true ->
  bv_unsigned (getr (ms_regs ms1) 10%bv) = svz (fun n => bv_unsigned (ew E n)) t.
Proof. intros E s1 ms1 t HS Ht Hok. rewrite (st_okF_regs_ok zsegs E s1 ms1 HS 10%bv), Ht. apply svz_unsigned; [exact Hok | intros n; reflexivity]. Qed.
Lemma rd_leaf : forall E m1 rs b off n v h' a, mem_ok zsegs E m1 rs -> valN_at rs b off n = Some v -> 0 < n <= 8 ->
  a = base_val E b + off -> (forall x, mbyte zsegs (h_mem h') x = mbyte zsegs m1 x) -> svz_ok v = true ->
  rd h' n a (svz (fun n => bv_unsigned (ew E n)) v mod 2 ^ (8 * n)).
Proof.
intros E m1 rs b off n v h' a HM Hv Hn Ha Hm Hok. rewrite <- (svz_unsigned E _ v Hok (fun n => eq_refl)).
apply rd_of_bytes; [exact Hn|]. intros i Hi. rewrite Hm, Ha. exact (valN_at_sound E m1 rs b off n v HM Hv i Hi).
Qed.

(* conditions of a leaf as integer facts *)
Ltac conds_p HC := repeat match type of HC with
  | True => clear HC
  | acond_ok ?E (mkAC ?c ?a ?b) /\ _ => let H := fresh "HP" in destruct HC as [H HC];
       apply (acond_p E c a b eq_refl eq_refl) in H; cbn [svz] in H
  | acond_ok ?E (mkAC ?c ?a ?b) => apply (acond_p E c a b eq_refl eq_refl) in HC; cbn [svz] in HC
  end.
Ltac revert_bt := repeat match goal with H : bt_p _ _ _ |- _ => revert H end.
Ltac zgoal := revert_bt; cbn [bt_p]; zunf; zeval; zbits; zeval; zdestr; intros; lia.
Lemma Forall_conds : forall E l, Forall (acond_ok E) l -> conds_ok E l.
Proof. intros E l H. induction H; [exact I | split; assumption]. Qed.
(* a contract read at return, from the chunk the leaf holds there (rd and rds forms) *)
Ltac rd_try E HM1 s1 b off n :=
  let v := eval vm_compute in (valN_at (ss_mem s1) b off n) in
  let m1 := lazymatch type of HM1 with mem_ok _ _ ?m _ => m end in
  lazymatch v with
  | Some ?t =>
    first
    [ eexists; split;
      [ apply (rd_leaf E m1 (ss_mem s1) b off n t); [exact HM1 | vm_compute; reflexivity | lia | cbn [base_val]; lia | intros; apply hmem0_mbyte | reflexivity]
      | cbn [svz] ]
    | eexists; split;
      [ eexists; split;
        [ apply (rd_leaf E m1 (ss_mem s1) b off n t); [exact HM1 | vm_compute; reflexivity | lia | cbn [base_val]; lia | intros; apply hmem0_mbyte | reflexivity]
        | reflexivity ]
      | cbn [svz] ] ]
  end.
Ltac disj_tac := cbn [pairwise_disjoint all_disjoint]; unfold extent_disjoint; cbn [r_base r_lo r_hi base_val];
  repeat match goal with |- _ /\ _ => split | |- True => exact I | |- _ => lia end.
Ltac notowned_tac := let x := fresh "x" in let r := fresh "r" in let Hi := fresh "Hin" in let Hr := fresh "Hr" in
  intros x (r & Hi & Hr); cbn [In fh_M] in Hi;
  repeat (destruct Hi as [<-|Hi]; [cbn [r_base r_wlo r_whi base_val] in Hr;
    first [ lia | match goal with V : hrange _ _ _ |- _ => apply (hrange_notowned _ _ _ _ V); lia end ] |]);
  destruct Hi.
Ltac hsame_tac Hfr := apply (hsame_of_frame _ _ _ _ _ _ _ _ _ _ Hfr);
  let x := fresh "x" in let Hx := fresh "Hx" in let r := fresh "r" in let Hi := fresh "Hin" in let Hr := fresh "Hr" in let Hn := fresh "Hns" in
  intros x Hx (r & Hi & Hr) Hn; cbn [In fh_M] in Hi;
  repeat (destruct Hi as [<-|Hi]; [cbn [r_base r_wlo r_whi base_val] in Hr; unfold rng, no_fp; lia|]); destruct Hi.
Lemma acond_intro : forall E c a b, svz_ok a = true -> svz_ok b = true ->
  bt_p c (svz (fun n => bv_unsigned (ew E n)) a) (svz (fun n => bv_unsigned (ew E n)) b) -> acond_ok E (mkAC c a b).
Proof. intros E c a b Ha Hb H. apply (proj2 (acond_p E c a b Ha Hb)). exact H. Qed.
(* a register of a leaf as an integer, after the kit's byte-reassembly folding (FoldBytes.fold_bytes_sound) *)
Definition simp0 (v : sv) : sv := match v with SAlu ALU_ADD t (SLit 0) => t | _ => v end.
Lemma simp0_ok : forall E v, sv_denot E (simp0 v) = sv_denot E v.
Proof.
intros E v. destruct v as [| | op a b | | | | | | | |]; try reflexivity. destruct op; try reflexivity.
destruct b as [z| | | | | | | | | |]; try reflexivity. destruct z as [|p|p]; try reflexivity.
cbn [simp0 sv_denot]. symmetry. apply bv_eq. cbn [alu64 alu]. rewrite bv_add_unsigned.
change (bv_unsigned (Z_to_bv 64 0)) with 0. rewrite Z.add_0_r. apply bv_wrap_small. apply (bv_unsigned_in_range 64).
Qed.
Lemma reg_val : forall E s1 ms1 (r : reg) t t', st_okF zsegs E s1 ms1 -> sr_get (ss_regs s1) r = t ->
  fold_bytes (ss_facts s1) (simp0 t) = t' -> svz_ok t' = true ->
  bv_unsigned (getr (ms_regs ms1) r) = svz (fun n => bv_unsigned (ew E n)) t'.
Proof.
intros E s1 ms1 r t t' HS Ht Hf Hok. rewrite (st_okF_regs_ok zsegs E s1 ms1 HS r), Ht.
rewrite <- (simp0_ok E t), <- (fold_bytes_sound E (ss_facts s1) (simp0 t) (st_okF_facts zsegs E s1 ms1 HS)), Hf.
apply svz_unsigned; [exact Hok | intros n; reflexivity].
Qed.
(* a run of zero bytes at a leaf, whatever the chunking *)
Definition zeros_at (rs : smem) (b : option nat) (off : Z) (n : nat) : bool :=
  forallb (fun i => match valN_at rs b (off + Z.of_nat i) 1 with Some (SLit 0) => true | _ => false end) (seq 0 n).
Lemma zeros_at_sound : forall E m rs b off n, mem_ok zsegs E m rs -> zeros_at rs b off n = true ->
  forall i, 0 <= i < Z.of_nat n -> mbyte zsegs m (base_val E b + off + i) = Some (Z_to_bv 8 0).
Proof.
intros E m rs b off n HM Hz i Hi. unfold zeros_at in Hz. rewrite forallb_forall in Hz.
specialize (Hz (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in Hz by lia.
destruct (valN_at rs b (off + i) 1) as [v|] eqn:Hv; [|discriminate Hz].
destruct v as [z| | | | | | | | | |]; try discriminate Hz. destruct z; try discriminate Hz.
pose proof (valN_at_sound E m rs b (off + i) 1 (SLit 0) HM Hv 0 ltac:(lia)) as H.
replace (base_val E b + (off + i) + 0) with (base_val E b + off + i) in H by lia. rewrite H.
try (f_equal; unfold byte_of_word; cbn [sv_denot]; rewrite unsigned_lit; reflexivity).
Qed.
Lemma zero_rd : forall h n a, 0 < n <= 8 -> (forall i, 0 <= i < n -> mbyte zsegs (h_mem h) (a + i) = Some (Z_to_bv 8 0)) -> rd h n a 0.
Proof.
intros h n a Hn H. split; [lia|]. intros k Hk. rewrite H by lia. rewrite le_byte_zero. reflexivity.
Qed.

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
From NativeWorld.FnPc Require Import FgDefs FgSound CLang FnOwn.
Ltac forall_split := lazymatch goal with
  | |- Forall _ [] => apply Forall_nil
  | |- Forall _ (_ :: _) => apply Forall_cons; [|forall_split]
  end.
Ltac zdestr1 c := let H := fresh "Hc" in destruct c eqn:H;
       [ first [apply Z.ltb_lt in H | apply Z.eqb_eq in H | apply Z.leb_le in H | idtac]
       | first [apply Z.ltb_ge in H | apply Z.eqb_neq in H | apply Z.leb_gt in H | idtac] ].
Ltac zdestr := repeat match goal with
  | |- context [if ?c then _ else _] => zdestr1 c
  | H : context [if ?c then _ else _] |- _ => zdestr1 c
  end.
Ltac zunf := unfold zalu64, zalu32, zmd64, zmd32, zext_low in *; unfold zalu_raw, zmd_raw in *; cbv beta iota zeta in *;
  unfold zcanon, M64, sgn, bv_swrap, bv_wrap, bv_half_modulus, bv_modulus, zu32 in *; cbv beta iota in *; cbn [Z.of_N] in *.
Ltac zarith := zunf; zdestr; lia.
Ltac zlit x := lazymatch x with Zpos _ => idtac | Z0 => idtac | Zneg _ => idtac end.
Ltac zev1 t := match t with
  | context [Z.land ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.land a b) in change (Z.land a b) with v in *
  | context [Z.lor ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.lor a b) in change (Z.lor a b) with v in *
  | context [Z.lxor ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.lxor a b) in change (Z.lxor a b) with v in *
  | context [Z.shiftr ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.shiftr a b) in change (Z.shiftr a b) with v in *
  | context [Z.shiftl ?a ?b] => zlit a; zlit b; let v := eval vm_compute in (Z.shiftl a b) in change (Z.shiftl a b) with v in *
  | context [?a mod ?b] => zlit a; zlit b; let v := eval vm_compute in (a mod b) in change (a mod b) with v in *
  | context [2 ^ ?b] => zlit b; let v := eval vm_compute in (2 ^ b) in change (2 ^ b) with v in *
  | context [?a * ?b] => zlit a; zlit b; let v := eval vm_compute in (a * b) in change (a * b) with v in *
  | context [?a - ?b] => zlit a; zlit b; let v := eval vm_compute in (a - b) in change (a - b) with v in *
  | context [?a + ?b] => zlit a; zlit b; let v := eval vm_compute in (a + b) in change (a + b) with v in *
  | context [?a / ?b] => zlit a; zlit b; let v := eval vm_compute in (a / b) in change (a / b) with v in *
  end.
Ltac zeval := repeat match goal with |- ?g => zev1 g | H : ?t |- _ => zev1 t end.
Ltac zb1 t := match t with
  | context [(Z.lxor (?a mod 18446744073709551616) 18446744073709551615) mod 18446744073709551616] => rewrite (lxor_ones64 a) in *
  | context [Z.lxor ?a (-1)] => rewrite (lxor_m1 a) in *
  | context [Z.land ?a ?m] => zlit m;
      first [ rewrite (land_mask a 1 m) in * by (lia || reflexivity) | rewrite (land_mask a 8 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 16 m) in * by (lia || reflexivity) | rewrite (land_mask a 32 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 63 m) in * by (lia || reflexivity) | rewrite (land_mask a 64 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 6 m) in * by (lia || reflexivity) | rewrite (land_mask a 5 m) in * by (lia || reflexivity)
            | rewrite (land_mask a 2 m) in * by (lia || reflexivity) | rewrite (land_mask a 4 m) in * by (lia || reflexivity) ]
  | context [Z.shiftr ?a ?k] => zlit k; rewrite (Z.shiftr_div_pow2 a k) in * by lia
  | context [Z.shiftl ?a ?k] => zlit k; rewrite (Z.shiftl_mul_pow2 a k) in * by lia
  end.
Ltac zbits := repeat match goal with |- ?g => zb1 g | H : ?t |- _ => zb1 t end.
Ltac zarith2 := zunf; zeval; zbits; zeval; zdestr; lia.
Ltac conds_p HC := repeat match type of HC with
  | True => clear HC
  | acond_ok ?E (mkAC ?c ?a ?b) /\ _ => let H := fresh "HP" in destruct HC as [H HC];
       apply (acond_p E c a b eq_refl eq_refl) in H; cbn [svz] in H
  | acond_ok ?E (mkAC ?c ?a ?b) => apply (acond_p E c a b eq_refl eq_refl) in HC; cbn [svz] in HC
  end.
Ltac revert_bt := repeat match goal with H : bt_p _ _ _ |- _ => revert H end.
Ltac zgoal := revert_bt; cbn [bt_p]; zunf; zeval; zbits; zeval; zdestr; intros; lia.
Ltac rd_try E HM1 s1 b off n :=
  let v := eval vm_compute in (valN_at (ss_mem s1) b off n) in
  let m1 := lazymatch type of HM1 with mem_ok _ _ ?m _ => m end in
  lazymatch v with
  | Some ?t =>
    first
    [ eexists; split;
      [ apply (rd_leaf E m1 (ss_mem s1) b off n t); [exact HM1 | vm_compute; reflexivity | lia | cbn [base_val]; lia | intros; apply hmem0_mbyte | reflexivity]
      | cbn [svz] ]
    | eexists; split;
      [ eexists; split;
        [ apply (rd_leaf E m1 (ss_mem s1) b off n t); [exact HM1 | vm_compute; reflexivity | lia | cbn [base_val]; lia | intros; apply hmem0_mbyte | reflexivity]
        | reflexivity ]
      | cbn [svz] ] ]
  end.
Ltac disj_tac := cbn [pairwise_disjoint all_disjoint]; unfold extent_disjoint; cbn [r_base r_lo r_hi base_val];
  repeat match goal with |- _ /\ _ => split | |- True => exact I | |- _ => lia end.
Ltac notowned_tac := let x := fresh "x" in let r := fresh "r" in let Hi := fresh "Hin" in let Hr := fresh "Hr" in
  intros x (r & Hi & Hr); cbn [In fh_M] in Hi;
  repeat (destruct Hi as [<-|Hi]; [cbn [r_base r_wlo r_whi base_val] in Hr;
    first [ lia | match goal with V : hrange _ _ _ |- _ => apply (hrange_notowned _ _ _ _ V); lia end ] |]);
  destruct Hi.
Ltac hsame_tac Hfr := apply (hsame_of_frame _ _ _ _ _ _ _ _ _ _ Hfr);
  let x := fresh "x" in let Hx := fresh "Hx" in let r := fresh "r" in let Hi := fresh "Hin" in let Hr := fresh "Hr" in let Hn := fresh "Hns" in
  intros x Hx (r & Hi & Hr) Hn; cbn [In fh_M] in Hi;
  repeat (destruct Hi as [<-|Hi]; [cbn [r_base r_wlo r_whi base_val] in Hr; unfold rng, no_fp; lia|]); destruct Hi.
