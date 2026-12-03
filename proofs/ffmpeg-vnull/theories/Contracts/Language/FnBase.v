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
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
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
(* FnBase: the shared layer of the function-level pieces (the contract prototype, 2026-11-12).
   - Head patterns for an instruction run that starts at a function entry or a return point: every integer register
     an atom (atom n = register n, x0 = 0), every FP register an atom (100 + n), the values the run reads from memory
     atoms 200 + i (FnPBase's layout, with the extra atoms).  h_st_ok: a concrete state is st_okF of a head.
   - Small checkers on symbolic states with their soundness lemmas: wr8 (eight bytes inside a write range),
     keepr (ra, callee-saved and FP registers syntactically unchanged by a run).
   - The uniform parts of a function contract: fn_ret (the configuration back at the caller) and the null/pointwise
     memory facts.  Contracts themselves are stated per function (FnAvFree, FnAvFreep, FnChl) in this vocabulary;
     no file of statements names an address: a contract is  forall pc-independent Pre/Post, and  X_holds pc  is
     proved for the pc of the per-binary table FnBin. *)
From Skel Require Import SkCut.
Import ListNotations.
Open Scope Z_scope.

Definition h_regs : list sv := map (fun r => if Nat.eqb r 0 then SLit 0 else SOff r 0) (seq 0 32).
Definition h_fregs : list sv := map (fun r => SOff (100 + r) 0) (seq 0 32).
Definition h_env (regs fregs : bvmap 5 word) (xs : nat -> word) : env :=
  mkEnv (fun n => if Nat.ltb n 32 then getr regs (Z_to_bv 5 (Z.of_nat n))
                  else if Nat.leb 100 n && Nat.ltb n 132 then reg_get fregs (Z_to_bv 5 (Z.of_nat (n - 100)))
                  else xs (n - 200)%nat)
        (fun _ => []).
Definition h_head (pc : Z) (M : smem) : sstate := mkSST pc h_regs h_fregs M None (mkFacts [] [] []).

Lemma reg_cases : forall r : reg, exists m, (m < 32)%nat /\ r = Z_to_bv 5 (Z.of_nat m).
Proof.
intros r. pose proof (bv_unsigned_in_range _ r) as Hr. change (bv_modulus 5) with 32 in Hr.
exists (Z.to_nat (bv_unsigned r)). split; [lia|].
apply bv_eq. rewrite Z_to_bv_unsigned. change (bv_wrap 5 (Z.of_nat (Z.to_nat (bv_unsigned r)))) with (Z.of_nat (Z.to_nat (bv_unsigned r)) mod 32).
rewrite Z.mod_small by lia. lia.
Qed.
Lemma denot_off0 : forall E n, sv_denot E (SOff n 0) = ew E n.
Proof. intros. cbn [sv_denot]. rewrite Z.add_0_r, Z_to_bv_bv_unsigned. reflexivity. Qed.

Lemma h_regs_ok : forall regs fregs xs, regs_ok (h_env regs fregs xs) h_regs regs.
Proof.
intros regs fregs xs r. destruct (reg_cases r) as (m & Hlt & ->).
do 32 (destruct m as [|m]; [
  lazymatch goal with |- getr ?rr ?r = _ =>
    let v := eval vm_compute in (sr_get h_regs r) in change (getr rr r = sv_denot (h_env regs fregs xs) v) end;
  first [reflexivity | rewrite denot_off0; reflexivity] |]).
lia.
Qed.
Lemma h_fregs_ok : forall regs fregs xs, fregs_ok (h_env regs fregs xs) h_fregs fregs.
Proof.
intros regs fregs xs r. destruct (reg_cases r) as (m & Hlt & ->).
do 32 (destruct m as [|m]; [
  lazymatch goal with |- reg_get ?rr ?r = _ =>
    let v := eval vm_compute in (sfr_get h_fregs r) in change (reg_get rr r = sv_denot (h_env regs fregs xs) v) end;
  rewrite denot_off0; reflexivity |]).
lia.
Qed.
Lemma h_ew_x : forall regs fregs xs i, ew (h_env regs fregs xs) (200 + i) = xs i.
Proof.
intros. unfold h_env. cbn [ew].
destruct (Nat.ltb (200 + i) 32) eqn:H1; [apply Nat.ltb_lt in H1; lia|].
destruct (Nat.leb 100 (200 + i) && Nat.ltb (200 + i) 132) eqn:H2.
- apply andb_prop in H2 as [_ H2]. apply Nat.ltb_lt in H2. lia.
- f_equal. lia.
Qed.
Lemma h_ew_r : forall regs fregs xs (n : nat), (n < 32)%nat -> ew (h_env regs fregs xs) n = getr regs (Z_to_bv 5 (Z.of_nat n)).
Proof. intros. unfold h_env. cbn [ew]. destruct (Nat.ltb n 32) eqn:H1; [reflexivity | apply Nat.ltb_ge in H1; lia]. Qed.

Section b. Context {fx : FPState}.
(* a concrete state at a head *)
Lemma h_st_ok : forall pc M xs regs mem, frm_zero fp_csr ->
  mem_ok zsegs (h_env regs fp_regs xs) mem M ->
  st_okF zsegs (h_env regs fp_regs xs) (h_head pc M) (mkst regs (Z_to_bv 64 pc) mem (seg_rom zsegs)).
Proof.
intros pc M xs regs mem Hf HM. unfold st_okF, h_head; cbn [ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts resv_denot].
split; [apply h_fregs_ok|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hf|].
split; [reflexivity|]. split; [apply h_regs_ok|]. split; [exact HM|]. split; [exact I| split; exact I].
Qed.
End b.

Lemma mem_ok_one : forall E m r, region_wf r = true -> region_ok zsegs E m r -> mem_ok zsegs E m [r].
Proof. intros E m r Hw Hr. split; [cbn; rewrite Hw; reflexivity| split; [constructor; [exact Hr| constructor]| split; exact I]]. Qed.

(* ---------- eight bytes at base + off inside a write range ---------- *)
Definition wr8 (rs : smem) (b : option nat) (off : Z) : bool :=
  existsb (fun r => obase_eqb (r_base r) b && (r_wlo r <=? off) && (off + 8 <=? r_whi r) && (r_lo r <=? r_wlo r) && (r_whi r <=? r_hi r)) rs.
Lemma wr8_sound : forall E m rs b off, mem_ok zsegs E m rs -> wr8 rs b off = true ->
  0 <= base_val E b + off /\ base_val E b + off + 8 <= 2 ^ 64 /\
  (forall i, 0 <= i < 8 -> writable_at zsegs m (base_val E b + off + i) /\ in_wrange E rs (base_val E b + off + i)).
Proof.
intros E m rs b off HM H. unfold wr8 in H. apply existsb_exists in H as (r & Hin & H).
repeat rewrite andb_true_iff in H. destruct H as ((((Hb & H1) & H2) & H3) & H4).
apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2. apply Z.leb_le in H3. apply Z.leb_le in H4.
destruct (mem_ok_region zsegs E m rs r HM Hin) as (Hlo & Hhi & Hw & _). rewrite Hb in *.
split; [lia|]. split; [lia|]. intros i Hi. split.
- replace (base_val E b + off + i) with (base_val E b + (off + i)) by lia. apply Hw. lia.
- exists r. split; [exact Hin|]. rewrite Hb. lia.
Qed.

(* ---------- a run keeps ra, the callee-saved registers and the FP registers ---------- *)
Definition cs_list : list Z := [1; 2; 3; 4; 8; 9; 18; 19; 20; 21; 22; 23; 24; 25; 26; 27].
Definition keepr (e S : sstate) : bool :=
  forallb (fun r => sv_eqb (sr_get (ss_regs S) (Z_to_bv 5 r)) (sr_get (ss_regs e) (Z_to_bv 5 r))) cs_list
  && forallb (fun n => sv_eqb (sfr_get (ss_fregs S) (Z_to_bv 5 (Z.of_nat n))) (sfr_get (ss_fregs e) (Z_to_bv 5 (Z.of_nat n)))) (seq 0 32)
  && match ss_resv S with None => true | Some _ => false end.
Lemma keepr_ok : forall E e S ms ms1, keepr e S = true -> st_okF zsegs E e ms -> st_okF zsegs E S ms1 ->
  getr (ms_regs ms1) 1 = getr (ms_regs ms) 1 /\ regs_preserved (ms_regs ms) (ms_regs ms1) /\
  (forall r, reg_get (ms_fregs ms1) r = reg_get (ms_fregs ms) r) /\ ss_resv S = None.
Proof.
intros E e S ms ms1 Hk He HS. unfold keepr in Hk. apply andb_true_iff in Hk as (Hk & Hr).
apply andb_true_iff in Hk as (Hc & Hf).
destruct (ss_resv S) eqn:HrS; [discriminate|].
pose proof (st_okF_regs_ok zsegs E e ms He) as Re. pose proof (st_okF_regs_ok zsegs E S ms1 HS) as RS.
assert (Hcs : forall r, In r cs_list -> getr (ms_regs ms1) (Z_to_bv 5 r) = getr (ms_regs ms) (Z_to_bv 5 r)).
{ intros r Hin. rewrite RS, Re. pose proof (proj1 (forallb_forall _ _) Hc r Hin) as Hq. apply sv_eqb_eq in Hq. rewrite Hq. reflexivity. }
destruct HS as (Sf & _). destruct He as (Ef & _).
split; [exact (Hcs 1 ltac:(cbn; tauto))|].
split; [intros r Hr0; apply Hcs; unfold callee_saved in Hr0; cbn; lia|].
split; [|reflexivity].
intros r. destruct (reg_cases r) as (m & Hlt & ->). rewrite Sf, Ef.
assert (Hin : In m (seq 0 32)) by (apply in_seq; lia).
pose proof (proj1 (forallb_forall _ _) Hf m Hin) as Hq. apply sv_eqb_eq in Hq. rewrite Hq. reflexivity.
Qed.

(* ---------- the configuration back at the caller ---------- *)
Definition fn_ret {fx : FPState} (ra : word) (regs' : bvmap 5 word) (mem' : word -> option byte) (md' : Model) : config :=
  mkCfg (mkst regs' ra mem' (seg_rom zsegs)) md'.
(* the FP part every contract here promises: rounding mode still round-to-nearest, FP registers unchanged *)
Definition fp_kept (fx fx' : FPState) : Prop :=
  frm_zero (@fp_csr fx') /\ forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx) r.

End NativeWorldImage.
