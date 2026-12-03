(* Experiment 16: av_buffer_unref, non-NULL, last reference, default free. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.Reusable.YN08.
Require NativeWorld.Lib.Reusable.YL0k.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare SeqExec.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From ProofKit.Reusable Require Import YO0g YO0q.
From NativeWorld Require Import YH00 YH02 ZImage.
From NativeWorld.Lib.Reusable Require YN0c.
From NativeWorld.Exp Require Import AlProof AlPre AlGlue PostK PmPre PmGlue AlBig4 Mset0.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Impl0.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Refuse.
From NativeWorld.ZERO12V.Codec.Lang Require Import CallSiteK.
From NativeWorld.Exp Require Import AvPreAll AvGlueAll AvmzRun AvmzRun2.
From NativeWorld.ZERO12V.Codec.Alloc Require Import PmBridge AvBridgeAll Avmz AllocFacts.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import AbSpec.
From ProofKit.Reusable Require Import YK1a YP0m YP0e YP09 YP02 YP0l YP0k YP03.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import FStep.
From Exp Require Import Exp7 StepX EngAmo EngBr EngChunk EngY FoldBytes.
From Exp Require Import FnBaseH.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Eng.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import AbSpec.
From NativeWorld.ZERO12V.Codec.Lang Require Import CallKit.
From NativeWorld.Exp Require Import BaRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Ba.
From NativeWorld.Exp Require Import RsRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Rs.
From NativeWorld.Exp Require Import FrRun UnRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FreeChain Fr RsUn.
From NativeWorld.Exp Require Import FpRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fp FreeCall.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.







Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation nat_to_reg := NativeWorld.Lib.Reusable.YN07.nat_to_reg (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation src0tbl := NativeWorld.YH00.src0tbl (only parsing).
Local Notation src0tbl_ok := (@NativeWorld.YH00.src0tbl_ok native_image_ctx) (only parsing).

(* ---------- (1) entry -> the call of av_freep(bufp) ---------- *)
Section s1. Context {fx : FPState}.
Variables (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (r bf : Z).
Let sp := spZ regs.
Let a := bv_unsigned (getr regs 10).
Definition Qb1 (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 FP_ENTRY) mem' (seg_rom src0segs)) md /\
  frm_zero (@fp_csr fx') /\ (forall q, reg_get (@fp_regs fx') q = reg_get (@fp_regs fx) q) /\
  getr regs' 1 = Z_to_bv 64 BU_R1 /\ getr regs' 2 = Z_to_bv 64 (sp - 32) /\ getr regs' 8 = Z_to_bv 64 bf /\ getr regs' 9 = getr regs 9 /\
  getr regs' 10 = getr regs 10 /\
  (forall i, In i callee_rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) /\
  (forall x : word, ~ (sp - 32 <= bv_unsigned x < sp) -> mem' x = mem x) /\
  (forall y, sp - 32 <= y < sp -> writable_at src0segs mem' y) /\
  word_mem src0segs mem' (sp - 24) (bv_unsigned (getr regs 9)) /\ word_mem src0segs mem' (sp - 16) (bv_unsigned (getr regs 8)) /\
  word_mem src0segs mem' (sp - 8) (bv_unsigned (getr regs 1)).
Theorem bu1_SR : frm_zero (@fp_csr fx) -> m_halted md = None -> m_vm_lazy md = [] ->
  sp mod 16 = 0 /\ CEIL_MIN + 8192 <= sp < 2 ^ 63 -> 4096 <= a <= 2 ^ 47 -> 4096 <= r <= 2 ^ 47 -> r mod 16 = 0 -> 0 <= bf < 2 ^ 64 -> bf <> 0 ->
  (forall y, sp - 32 <= y < sp -> writable_at src0segs mem y) ->
  word_mem src0segs mem a r -> word_mem src0segs mem r bf ->
  a + 8 <= sp - 32 \/ sp <= a -> r + 24 <= sp - 32 -> a + 8 <= r \/ r + 24 <= a ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 BU_ENTRY) mem (seg_rom src0segs)) md) Qb1.
Proof.
intros Hfrm Hh Hl Hsp Ha Hr Hr16 Hbf Hbf0 Wstk Cc Cr D1 D2 D3.
set (xs := fun i : nat => match i with O => Z_to_bv 64 r | _ => Z_to_bv 64 bf end).
set (E := h_env regs (@fp_regs fx) xs).
assert (R5 : forall n : nat, (n < 32)%nat -> ew E n = getr regs (Z_to_bv 5 (Z.of_nat n))) by (intros n Hn; exact (h_ew_r regs _ xs n Hn)).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (rewrite (R5 2%nat ltac:(lia)); reflexivity).
assert (EW10 : bv_unsigned (ew E 10) = a) by (rewrite (R5 10%nat ltac:(lia)); reflexivity).
assert (EWr : ew E aRf = Z_to_bv 64 r) by exact (h_ew_x regs _ xs 0).
assert (EWb : ew E aBf = Z_to_bv 64 bf) by exact (h_ew_x regs _ xs 1).
assert (EWru : bv_unsigned (ew E aRf) = r) by (rewrite EWr; apply U64g; lia).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (B10v : base_val E (Some 10%nat) = a) by exact EW10.
assert (Brv : base_val E (Some aRf) = r) by exact EWru.
assert (HS0 : st_okF src0segs E bu10 (@mkst fx regs (Z_to_bv 64 BU_ENTRY) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split.
    + constructor; [|constructor; [|constructor; [|constructor]]]; unfold region_ok; cbn [bu1_stk bu1_cell bu1_ref r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B2v, ?B10v, ?Brv.
      * split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wstk; lia | constructor].
      * split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
        constructor; [|constructor]. apply (chunkv8_ok E _ _ 0 (SOff aRf 0) r); [lia | rewrite denot_off0; exact EWr | rewrite Z.add_0_r; exact Cc].
      * split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
        constructor; [|constructor]. apply (chunkv8_ok E _ _ 0 (SOff aBf 0) bf); [lia | rewrite denot_off0; exact EWb | rewrite Z.add_0_r; exact Cr].
    + cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [bu1_stk bu1_cell bu1_ref r_base r_lo r_hi]. rewrite B2v, B10v, Brv. repeat split; lia.
  - split; [| cbn; tauto]. cbn [atoms_ok bu1G f_atoms]. unfold afact_ok, spf, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW10, EWru. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
destruct bu1_chain_ok as (S1 & P1 & V1 & FR & CL & CR & CM).
destruct (sym_run_toY_sound src0segs src0tbl src0tbl_ok 200 FP_ENTRY E bu10 (fst bu_r1) (snd bu_r1) _ HS0 (surjective_pairing _)) as (ms1 & M1 & K1 & _ & F1).
rewrite S1 in K1.
eapply SR_msteps; [exact Hh | exact Hl | exact M1|]. apply SR_ret.
destruct (okF_end regs _ xs _ ms1 K1 V1 FR) as (Hms & Q5 & Qf & Q7 & Q8). fold E in Q7, Q8. rewrite P1 in Hms.
rewrite CM in Q8. destruct Q8 as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & Hc1).
cbn [bu1_stk r_base r_wlo r_whi] in Hw1. cbn [bu1_stk r_base r_chunks bu1_cs] in Hc1. rewrite B2v in Hw1. rewrite B2v in Hc1.
rewrite Forall_forall in Hc1.
assert (L5 : forall n : nat, (n < 32)%nat -> forall q : reg, q = Z_to_bv 5 (Z.of_nat n) -> sv_denot E (SOff n 0) = getr regs q)
  by (intros n Hn q ->; rewrite denot_off0; exact (R5 n Hn)).
assert (U5 : forall q : reg, 0 <= bv_unsigned (getr regs q) < 2 ^ 64) by (intros q; pose proof (bv_unsigned_in_range 64 (getr regs q)) as Q; unfold bv_modulus in Q; exact Q).
exists (fp_of ms1), (ms_regs ms1), (ms_mem ms1). split; [f_equal; exact Hms|].
split; [exact Q5|]. split; [exact Qf|].
split; [rewrite (rd_reg E _ _ _ 1%bv _ Q7 CL ltac:(cbn; tauto)); reflexivity|].
split.
{ rewrite (rd_reg E _ _ _ 2%bv _ Q7 CL ltac:(cbn; tauto)). cbn [sv_denot]. rewrite EW2. reflexivity. }
split; [rewrite (rd_reg E _ _ _ 8%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EWb|].
split; [rewrite (rd_reg E _ _ _ 9%bv _ Q7 CL ltac:(cbn; tauto)); apply (L5 9%nat ltac:(lia)); apply bv_eq; reflexivity|].
split; [rewrite (rd_reg E _ _ _ 10%bv _ Q7 CL ltac:(cbn; tauto)); apply (L5 10%nat ltac:(lia)); apply bv_eq; reflexivity|].
split; [exact (rd_rest regs _ xs _ _ Q7 CR)|].
split.
{ intros x Hx. apply F1. intros (rg & Hrg & Hy). cbn [ss_mem bu10 In] in Hrg.
  destruct Hrg as [<- | [<- | [<- | []]]]; cbn [bu1_stk bu1_cell bu1_ref r_base r_wlo r_whi] in Hy; rewrite ?B2v, ?B10v, ?Brv in Hy; clear - Hx Hy; lia. }
split; [intros y Hy; replace y with (sp + (y - sp)) by (clear; lia); apply Hw1; clear - Hy; lia|].
split; [|split].
- replace (sp - 24) with (sp + -24) by (clear; lia).
  apply (chunk_fld8 E _ sp (-24) (SOff 9 0) _ (U5 9%bv)); [rewrite (L5 9%nat ltac:(lia) 9%bv ltac:(apply bv_eq; reflexivity)); symmetry; apply Z_to_bv_bv_unsigned|].
  apply Hc1. cbn [In]. repeat (first [left; reflexivity | right]).
- replace (sp - 16) with (sp + -16) by (clear; lia).
  apply (chunk_fld8 E _ sp (-16) (SOff 8 0) _ (U5 8%bv)); [rewrite (L5 8%nat ltac:(lia) 8%bv ltac:(apply bv_eq; reflexivity)); symmetry; apply Z_to_bv_bv_unsigned|].
  apply Hc1. cbn [In]. repeat (first [left; reflexivity | right]).
- replace (sp - 8) with (sp + -8) by (clear; lia).
  apply (chunk_fld8 E _ sp (-8) (SOff 1 0) _ (U5 1%bv)); [rewrite (L5 1%nat ltac:(lia) 1%bv ltac:(apply bv_eq; reflexivity)); symmetry; apply Z_to_bv_bv_unsigned|].
  apply Hc1. cbn [In]. repeat (first [left; reflexivity | right]).
Qed.
End s1.

(* ---------- (2) after av_freep: refcount 1 -> 0 (amoadd.w), the indirect call of buf->free = av_buffer_default_free ---------- *)
Section s2. Context {fx : FPState}.
Variables (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (d oq : Z).
Let bf := bv_unsigned (getr regs 8).
Definition Qb2 (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 DFE) mem' (seg_rom src0segs)) md /\
  frm_zero (@fp_csr fx') /\ (forall q, reg_get (@fp_regs fx') q = reg_get (@fp_regs fx) q) /\
  getr regs' 1 = Z_to_bv 64 BU_R2 /\ getr regs' 2 = getr regs 2 /\ getr regs' 8 = getr regs 8 /\ getr regs' 9 = Z_to_bv 64 0 /\
  getr regs' 10 = Z_to_bv 64 oq /\ getr regs' 11 = Z_to_bv 64 d /\
  (forall i, In i callee_rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) /\
  (forall x : word, ~ (bf <= bv_unsigned x < bf + 48) -> mem' x = mem x) /\
  (forall y, bf <= y < bf + 48 -> writable_at src0segs mem' y).
Theorem bu2_SR : frm_zero (@fp_csr fx) -> m_halted md = None -> m_vm_lazy md = [] ->
  4096 <= bf <= 2 ^ 47 -> bf mod 16 = 0 -> 0 <= d < 2 ^ 64 -> 0 <= oq < 2 ^ 64 ->
  (forall y, bf <= y < bf + 48 -> writable_at src0segs mem y) ->
  word_mem src0segs mem bf d ->
  (forall k, (k < 4)%nat -> mbyte src0segs mem (bf + 16 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 1 4 k))) ->
  word_mem src0segs mem (bf + 24) DFE -> word_mem src0segs mem (bf + 32) oq ->
  (forall k, (k < 4)%nat -> mbyte src0segs mem (bf + 44 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0 4 k))) ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 BU_R1) mem (seg_rom src0segs)) md) Qb2.
Proof.
intros Hfrm Hh Hl Hbf Hbf16 Hd Hoq Wb C0 C16 C24 C32 C44.
set (xs := fun i : nat => match i with O => Z_to_bv 64 d | _ => Z_to_bv 64 oq end).
set (E := h_env regs (@fp_regs fx) xs).
assert (R5 : forall n : nat, (n < 32)%nat -> ew E n = getr regs (Z_to_bv 5 (Z.of_nat n))) by (intros n Hn; exact (h_ew_r regs _ xs n Hn)).
assert (EW8 : bv_unsigned (ew E 8) = bf) by (rewrite (R5 8%nat ltac:(lia)); reflexivity).
assert (EWd : ew E aDt = Z_to_bv 64 d) by exact (h_ew_x regs _ xs 0).
assert (EWo : ew E aOq = Z_to_bv 64 oq) by exact (h_ew_x regs _ xs 1).
assert (B8v : base_val E (Some 8%nat) = bf) by exact EW8.
assert (HS0 : st_okF src0segs E bu20 (@mkst fx regs (Z_to_bv 64 BU_R1) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [bu2_buf r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B8v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wb; lia|].
    constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]]].
    + apply (chunkv8_ok E _ _ 0 (SOff aDt 0) d); [lia | rewrite denot_off0; exact EWd | rewrite Z.add_0_r; exact C0].
    + apply (chunkv4_ok E _ _ 16 (SLit 1) 1); [lia | reflexivity | exact C16].
    + apply (chunkv8_ok E _ _ 24 (SLit DFE) DFE); [unfold DFE; lia | reflexivity | exact C24].
    + apply (chunkv8_ok E _ _ 32 (SOff aOq 0) oq); [lia | rewrite denot_off0; exact EWo | exact C32].
    + apply (chunkv4_ok E _ _ 44 (SLit 0) 0); [lia | reflexivity | exact C44].
  - split; [| cbn; tauto]. cbn [atoms_ok bu2G f_atoms]. unfold afact_ok. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW8. change (2 ^ 4) with 16. repeat split; lia. }
destruct bu2_chain_ok as (S1 & P1 & V1 & R1 & FR & CL & CR & (cs & CM)).
destruct (sym_run_toY_sound src0segs src0tbl src0tbl_ok 200 BU_CALL E bu20 (fst bu_r2) (snd bu_r2) _ HS0 (surjective_pairing _)) as (ms1 & M1 & K1 & _ & F1).
rewrite S1 in K1. destruct bu_v_call as [Vc1 Vc2].
destruct (okF_jl E (fst bu_r2) ms1 RU_W_CALL 12%bv 0%bv DFE DFE BU_R2 K1 V1 ltac:(intros fx'; rewrite P1; exact fetch_bu_call) (proj1 ru_e) ru_d_call R1 Vc1
  ltac:(rewrite P1; exact Vc2)) as (ms1' & St1 & K2 & Me1).
change (jl (fst bu_r2) DFE BU_R2) with bu2 in K2.
eapply SR_msteps; [exact Hh | exact Hl | exact M1|].
eapply SR_step; [exact Hh | exact Hl | exact (proj1 (proj2 (proj2 K1))) | exact St1|].
apply SR_ret.
destruct (okF_end regs _ xs _ ms1' K2 eq_refl FR) as (Hms & Q5 & Qf & Q7 & Q8). fold E in Q7, Q8.
change (ss_pc bu2) with DFE in Hms.
rewrite CM in Q8. destruct Q8 as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & _).
cbn [r_base r_wlo r_whi] in Hw1. rewrite B8v in Hw1.
assert (L5 : forall n : nat, (n < 32)%nat -> forall q : reg, q = Z_to_bv 5 (Z.of_nat n) -> sv_denot E (SOff n 0) = getr regs q)
  by (intros n Hn q ->; rewrite denot_off0; exact (R5 n Hn)).
exists (fp_of ms1'), (ms_regs ms1'), (ms_mem ms1'). split; [f_equal; exact Hms|].
split; [exact Q5|]. split; [exact Qf|].
split; [rewrite (rd_reg E _ _ _ 1%bv _ Q7 CL ltac:(cbn; tauto)); reflexivity|].
split; [rewrite (rd_reg E _ _ _ 2%bv _ Q7 CL ltac:(cbn; tauto)); apply (L5 2%nat ltac:(lia)); apply bv_eq; reflexivity|].
split; [rewrite (rd_reg E _ _ _ 8%bv _ Q7 CL ltac:(cbn; tauto)); apply (L5 8%nat ltac:(lia)); apply bv_eq; reflexivity|].
split; [rewrite (rd_reg E _ _ _ 9%bv _ Q7 CL ltac:(cbn; tauto)); reflexivity|].
split; [rewrite (rd_reg E _ _ _ 10%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EWo|].
split; [rewrite (rd_reg E _ _ _ 11%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EWd|].
split; [exact (rd_rest regs _ xs _ _ Q7 CR)|].
split.
{ intros x Hx. rewrite Me1. apply F1. intros (rg & Hrg & Hy). cbn [ss_mem bu20 In] in Hrg.
  destruct Hrg as [<- | []]. cbn [bu2_buf r_base r_wlo r_whi] in Hy. rewrite B8v in Hy. clear - Hx Hy. lia. }
intros y Hy. replace y with (bf + (y - bf)) by (clear; lia). apply Hw1. clear - Hy. lia.
Qed.
End s2.

(* ---------- (3) after buf->free: flags_internal 0 (s1), the frame popped, the tail jump av_free(buf) ---------- *)
Section s3. Context {fx : FPState}.
Variables (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (s1v s0v rav : Z).
Let sp := spZ regs.
Definition Qb3 (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 AVF) mem' (seg_rom src0segs)) md /\
  (forall x : word, mem' x = mem x) /\
  frm_zero (@fp_csr fx') /\ (forall q, reg_get (@fp_regs fx') q = reg_get (@fp_regs fx) q) /\
  getr regs' 1 = Z_to_bv 64 rav /\ getr regs' 2 = Z_to_bv 64 (sp + 32) /\ getr regs' 8 = Z_to_bv 64 s0v /\ getr regs' 9 = Z_to_bv 64 s1v /\
  getr regs' 10 = getr regs 8 /\
  (forall i, In i callee_rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)).
Theorem bu3_SR : frm_zero (@fp_csr fx) -> m_halted md = None -> m_vm_lazy md = [] ->
  sp mod 16 = 0 /\ CEIL_MIN + 8192 <= sp < 2 ^ 63 -> getr regs 9 = Z_to_bv 64 0 ->
  0 <= s1v < 2 ^ 64 -> 0 <= s0v < 2 ^ 64 -> 0 <= rav < 2 ^ 64 ->
  word_mem src0segs mem (sp + 8) s1v -> word_mem src0segs mem (sp + 16) s0v -> word_mem src0segs mem (sp + 24) rav ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 BU_R2) mem (seg_rom src0segs)) md) Qb3.
Proof.
intros Hfrm Hh Hl Hsp H9 Hs1 Hs0 Hra C8 C16 C24.
set (xs := fun i : nat => match i with 2%nat => Z_to_bv 64 s1v | 3%nat => Z_to_bv 64 s0v | _ => Z_to_bv 64 rav end).
set (E := h_env regs (@fp_regs fx) xs).
assert (R5 : forall n : nat, (n < 32)%nat -> ew E n = getr regs (Z_to_bv 5 (Z.of_nat n))) by (intros n Hn; exact (h_ew_r regs _ xs n Hn)).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (rewrite (R5 2%nat ltac:(lia)); reflexivity).
assert (EW1 : ew E aS1r = Z_to_bv 64 s1v) by exact (h_ew_x regs _ xs 2).
assert (EW0 : ew E aS0r = Z_to_bv 64 s0v) by exact (h_ew_x regs _ xs 3).
assert (EWa : ew E aRAr = Z_to_bv 64 rav) by exact (h_ew_x regs _ xs 4).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (HS0 : st_okF src0segs E bu30 (@mkst fx regs (Z_to_bv 64 BU_R2) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | | |]; fold E.
  - intros q. destruct (bv_eqb q 9) eqn:Eq9.
    + apply bv_eqb_eq in Eq9. subst q. rewrite sr_get_set_same by reflexivity. exact H9.
    + rewrite sr_get_set_other by (intros ->; rewrite bv_eqb_refl in Eq9; discriminate). apply h_regs_ok.
  - split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [bu3_frame r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B2v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
    constructor; [|constructor; [|constructor; [|constructor]]].
    + apply (chunkv8_ok E _ _ 8 (SOff aS1r 0) s1v); [lia | rewrite denot_off0; exact EW1 | exact C8].
    + apply (chunkv8_ok E _ _ 16 (SOff aS0r 0) s0v); [lia | rewrite denot_off0; exact EW0 | exact C16].
    + apply (chunkv8_ok E _ _ 24 (SOff aRAr 0) rav); [lia | rewrite denot_off0; exact EWa | exact C24].
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2. change (2 ^ 4) with 16. repeat split; lia. }
destruct bu3_chain_ok as (S1 & P1 & V1 & FR & CL & CR & CM).
destruct (sym_run_toY_sound src0segs src0tbl src0tbl_ok 200 AVF E bu30 (fst bu_r3) (snd bu_r3) _ HS0 (surjective_pairing _)) as (ms1 & M1 & K1 & _ & F1).
rewrite S1 in K1.
eapply SR_msteps; [exact Hh | exact Hl | exact M1|]. apply SR_ret.
destruct (okF_end regs _ xs _ ms1 K1 V1 FR) as (Hms & Q5 & Qf & Q7 & Q8). fold E in Q7, Q8. rewrite P1 in Hms.
assert (L5 : forall n : nat, (n < 32)%nat -> forall q : reg, q = Z_to_bv 5 (Z.of_nat n) -> sv_denot E (SOff n 0) = getr regs q)
  by (intros n Hn q ->; rewrite denot_off0; exact (R5 n Hn)).
exists (fp_of ms1), (ms_regs ms1), (ms_mem ms1). split; [f_equal; exact Hms|].
split.
{ intros x. apply F1. intros (rg & Hrg & Hy). cbn [ss_mem bu30 In] in Hrg.
  destruct Hrg as [<- | []]. cbn [bu3_frame r_base r_wlo r_whi] in Hy. clear - Hy. lia. }
split; [exact Q5|]. split; [exact Qf|].
split; [rewrite (rd_reg E _ _ _ 1%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EWa|].
split; [rewrite (rd_reg E _ _ _ 2%bv _ Q7 CL ltac:(cbn; tauto)); cbn [sv_denot]; rewrite EW2; reflexivity|].
split; [rewrite (rd_reg E _ _ _ 8%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EW0|].
split; [rewrite (rd_reg E _ _ _ 9%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EW1|].
split; [rewrite (rd_reg E _ _ _ 10%bv _ Q7 CL ltac:(cbn; tauto)); apply (L5 8%nat ltac:(lia)); apply bv_eq; reflexivity|].
exact (rd_rest regs _ xs _ _ Q7 CR).
Qed.
End s3.

Section d. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis FRH2 : s_holds API (@S_free2 native_image_ctx rc) (ms_free B).
Hypothesis AFH : s_holds API (@S_free2 native_image_ctx rc) AVF.

(* av_buffer_unref(bufp), *bufp = r: the AVBufferRef block (24) at r, its AVBuffer block (48) at bf with refcount 1,
   free = av_buffer_default_free, flags_internal 0, and the data block (n) at d.  The three blocks are freed, in the
   order ref, data, buffer, and *bufp := NULL. *)
Definition S_buffer_unref1 : scontract (Z * Z * Z * Z * Z * Z * rbound) :=
  SC 8224 (fun x => let '(a, _, _, _, _, _, _) := x in [a]) (fun _ x y => let '(a, _, _, _, _, _, _) := x in a <= y < a + 8)
     (fun h x => let '(a, r, bf, d, n, oq, b) := x in
        4096 <= a <= 2 ^ 47 /\ 0 <= oq < 2 ^ 64 /\ 1 <= n /\
        (exists pr pb pd, In (pr, 24) (user_blocks (h_A h)) /\ In (pb, 48) (user_blocks (h_A h)) /\ In (pd, n) (user_blocks (h_A h)) /\
           ptr_addr (h_L h) pr = r /\ ptr_addr (h_L h) pb = bf /\ ptr_addr (h_L h) pd = d /\ (pd, n) <> (pr, 24) /\ (pd, n) <> (pb, 48)) /\
        h8 h a r /\ h8 h r bf /\ h8 h bf d /\ h4 h (bf + 16) 1 /\ h8 h (bf + 24) DFE /\ h8 h (bf + 32) oq /\ h4 h (bf + 44) 0 /\
        (forall k, 0 <= k < 8 -> writable_at zsegs (h_mem h) (a + k)) /\ cell_in h a /\
        (a + 8 <= r \/ r + 24 <= a) /\ (a + 8 <= bf \/ bf + 48 <= a) /\ (a + 8 <= d \/ d + n <= a) /\ res_ok (h_A h) b)
     (fun h x h' _ => let '(a, r, bf, d, n, oq, b) := x in exists p1 p2 p3,
        fchain (h_A h) [(p1, 24); (p2, n); (p3, 48)] (h_A h') /\
        ptr_addr (h_L h) p1 = r /\ ptr_addr (h_L h) p2 = d /\ ptr_addr (h_L h) p3 = bf /\
        (forall q k, In (q, k) (user_blocks (h_A h')) -> In (q, k) (user_blocks (h_A h))) /\
        (length (user_blocks (h_A h')) + 3 = length (user_blocks (h_A h)))%nat /\
        res_ok (h_A h') (rb_free (rb_free (rb_free b 24) n) 48) /\
        hframe_nl (fun y => (a <= y < a + 8) \/ (r <= y < r + 24) \/ (bf <= y < bf + 48) \/ (d <= y < d + n)) ctxX h h' /\
        h8 h' a 0)
     s_noexit.

Ltac mvb BB b0 := let k := fresh "k" in let Hk := fresh "Hk" in intros k Hk;
  match goal with |- mbyte _ _ ?x = _ => let H := fresh in pose proof (BB (x - b0)) as H;
    replace (b0 + (x - b0)) with x in H by lia; refine (eq_trans (H ltac:(lia)) _); clear H end.

Theorem av_buffer_unref1_holds : s_holds API S_buffer_unref1 BU_ENTRY.
Proof.
intros [fx L A regs mem md] [[[[[[a r] bf] d] n] oq] b]
  ((Hfrm & Harg & Hcp) & Hfp & (Ha & Hoq & Hn & (pr & pb & pd & Ipr & Ipb & Ipd & Apr & Apb & Apd & Nd1 & Nd2) & Ca & Cr & C0 & C16 & C24 & C32 & C44 & Wc & Hcell & Dr & Db & Dd & HR)).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp sc_pre S_buffer_unref1] in *.
unfold h8, h4, fld8, fld4 in Ca, Cr, C0, C16, C24, C32, C44. cbn [h_mem] in Ca, Cr, C0, C16, C24, C32, C44.
unfold cell_in in Hcell. cbn [hs h_L h_A s_L s_A] in Hcell.
assert (H10 : getr regs 10 = Z_to_bv 64 a) by (apply (argn regs _ 0%nat a _ Harg eq_refl ltac:(lia)); apply bv_eq; reflexivity).
pose proof Hcp as (HMR0 & HWF0 & Hbd0 & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & Hauxv).
destruct (mr_model B MR LAWS _ _ _ _ HMR0) as (Hh & Hlz & _).
pose proof YM05.alloc_ceiling_val as ACV. pose proof (@errno_low native_image_ctx) as EL.
pose proof (mr_blocks_range B MR LAWS L A mem md pr 24 HMR0 Ipr) as [Rr1 Rr2]. rewrite Apr in Rr1, Rr2.
pose proof (mr_blocks_range B MR LAWS L A mem md pb 48 HMR0 Ipb) as [Rb1 Rb2]. rewrite Apb in Rb1, Rb2.
pose proof (mr_blocks_range B MR LAWS L A mem md pd n HMR0 Ipd) as [Rd1 Rd2]. rewrite Apd in Rd1, Rd2.
pose proof (mr_blocks_aligned B MR LAWS L A mem md pr 24 HMR0 Ipr) as Hr16. rewrite Apr in Hr16.
pose proof (mr_blocks_aligned B MR LAWS L A mem md pb 48 HMR0 Ipb) as Hb16. rewrite Apb in Hb16.
assert (Hini : st_init_done A = true) by exact (init_done_of_block A (pr, 24) HWF0 Ipr).
pose proof (blk_disj API L A mem md pr 24 pd n HMR0 Ipr Ipd Nd1) as J1. rewrite Apd, Apr in J1.
pose proof (blk_disj API L A mem md pb 48 pd n HMR0 Ipb Ipd Nd2) as J2. rewrite Apd, Apb in J2.
pose proof (blk_disj API L A mem md pb 48 pr 24 HMR0 Ipb Ipr ltac:(intros Q; discriminate Q)) as J3. rewrite Apr, Apb in J3.
assert (Ea : bv_unsigned (getr regs 10) = a) by (rewrite H10; apply U64g; lia).
assert (U5 : forall q : reg, 0 <= bv_unsigned (getr regs q) < 2 ^ 64) by (intros q; pose proof (bv_unsigned_in_range 64 (getr regs q)) as Q; unfold bv_modulus in Q; exact Q).
set (sp := spZ regs) in *.
assert (D1 : a + 8 <= sp - 8224 \/ sp <= a).
{ destruct (Z_le_gt_dec sp a) as [|G]; [right; assumption|]. left.
  destruct (Z_le_gt_dec (a + 8) (sp - 8224)) as [|G2]; [assumption|]. exfalso.
  apply (Hfp (Z.max a (sp - 8224)) ltac:(lia)). left. fold sp. lia. }
assert (Ncell : forall y, a <= y < a + 8 -> ~ owned B L A y).
{ intros y Hy. destruct Hcell as [Hc|(q & k & Hq & Q1 & Q2)]; [apply (high_not_owned API L A mem md y HMR0); lia|].
  destruct (mr_blocks B MR LAWS L A mem md q k (y - ptr_addr L q) HMR0 Hq ltac:(lia)) as (_ & _ & _ & Hno).
  replace (ptr_addr L q + (y - ptr_addr L q)) with y in Hno by lia. exact Hno. }
assert (NE : forall q k x, In (q, k) (user_blocks A) -> ptr_addr L q <= x < ptr_addr L q + k -> ~ (errno_addr B <= x < errno_addr B + 4)).
{ intros q k x Hq Hx He. apply (errno_blk API AX L A mem md q k (x - ptr_addr L q) HMR0 Hq ltac:(lia)).
  replace (ptr_addr L q + (x - ptr_addr L q)) with x by lia. exact He. }
assert (M16 : (sp - 32) mod 16 = 0) by (replace (sp - 32) with (sp + (-2) * 16) by lia; rewrite Z_mod_plus_full; exact Hal).
unfold f_entry, f_at. cbn [s_fx s_regs s_mem s_md].
(* (1) entry -> av_freep *)
eapply SR_bind.
{ apply (@bu1_SR fx regs mem md r bf Hfrm Hh Hlz).
  - split; [exact Hal | fold sp; lia].
  - rewrite Ea. exact Ha.
  - lia.
  - exact Hr16.
  - lia.
  - lia.
  - intros y Hy. apply Hstk. fold sp in Hy |- *. lia.
  - rewrite Ea. exact Ca.
  - exact Cr.
  - rewrite Ea. fold sp. lia.
  - fold sp. lia.
  - rewrite Ea. exact Dr. }
intros c1 (fx1 & regs1 & mem1 & -> & Hfrm1 & Hfx1 & G1_1 & G1_2 & G1_8 & G1_9 & G1_10 & GC1 & Fm1 & Wf1 & S1w & S0w & RAw).
fold sp in G1_2, Fm1, Wf1, S1w, S0w, RAw.
assert (E01 : forall y, 0 <= y < 2 ^ 64 -> ~ (sp - 32 <= y < sp) -> eqv mem mem1 y) by (intros y Hy Hn'; apply eqv_w; apply Fm1; rewrite U64g by lia; exact Hn').
(* av_freep: the cell zeroed, tail jump to free *)
eapply SR_bind.
{ apply (@fp_SR native_image_ctx fx1 regs1 mem1 md r Hfrm1 Hh Hlz).
  - rewrite G1_10, Ea. exact Ha.
  - lia.
  - exact Hr16.
  - rewrite G1_10, Ea. intros y Hy. apply (proj1 (proj2 (E01 y ltac:(lia) ltac:(lia)))). replace y with (a + (y - a)) by lia. apply Wc. lia.
  - rewrite G1_10, Ea. apply (wm_eqv mem mem1 a r); [intros x Hx; apply E01; lia | exact Ca]. }
intros c2 (fx2 & regs2 & mem2 & -> & Hfrm2 & Hfx2 & G2_1 & G2_2 & G2_8 & G2_9 & G2_10 & GC2 & Fm2 & Wc2 & Zc2).
rewrite G1_10, Ea in Fm2, Wc2, Zc2.
assert (E12 : forall y, 0 <= y < 2 ^ 64 -> ~ (a <= y < a + 8) -> eqv mem1 mem2 y) by (intros y Hy Hn'; apply eqv_w; apply Fm2; rewrite U64g by lia; exact Hn').
assert (SP2 : spZ regs2 = sp - 32) by (unfold spZ; rewrite G2_2, G1_2; apply U64g; lia).
assert (HMR2 : MR L A mem2 md).
{ apply (MR_after API AX L A mem mem2 md (fun y => (sp - 32 <= y < sp) \/ (a <= y < a + 8)) HMR0); [intros y; lia | | |].
  - intros x Hx. rewrite Fm2 by (intros Q; apply Hx; right; exact Q). apply Fm1. intros Q. apply Hx. left. exact Q.
  - intros y [Hs|Hs]; [apply (high_not_owned API L A mem md y HMR0); lia | exact (Ncell y Hs)].
  - intros y [Hs|Hs] _; [|apply Wc2; exact Hs].
    apply (proj1 (proj2 (E12 y ltac:(lia) ltac:(lia)))). apply Wf1. exact Hs. }
assert (Hcp2 : call_pre_k B MR ALLOC_STACK L A regs2 mem2 md).
{ apply (next_pre API ALLOC_STACK L A regs2 mem2 md HMR2 HWF0 Hbd0 Hini).
  - rewrite G2_1, G1_1. unfold Hoare.ret_ok. apply bv_eq. vm_compute. reflexivity.
  - rewrite SP2. exact M16.
  - rewrite SP2. unfold ALLOC_STACK. lia.
  - rewrite SP2. lia.
  - intros x Hx. unfold scratch_k in Hx. rewrite SP2 in Hx. unfold ALLOC_STACK in Hx.
    assert (Hs8 : scratch_k B 8224 regs x) by (unfold scratch_k; fold sp; lia).
    assert (Nc : ~ (a <= x < a + 8)) by (intros Q; exact (Hfp x Q Hs8)).
    assert (Hx0 : 0 <= x < 2 ^ 64) by lia.
    apply (proj1 (proj2 (E12 x Hx0 Nc))). apply (proj1 (proj2 (E01 x Hx0 ltac:(lia)))).
    destruct Hx as [Hs|Hs]; [apply Hstk; fold sp; lia | apply Herr; exact Hs].
  - exact (eq_trans (GC2 4%nat ltac:(cbn; tauto)) (eq_trans (GC1 4%nat ltac:(cbn; tauto)) Htp)). }
change (mkCfg (@mkst fx2 regs2 (Z_to_bv 64 (ms_free B)) mem2 (seg_rom zsegs)) md) with (f_entry (ms_free B) (FS fx2 L A regs2 mem2 md)).
apply (free_call API AX (ms_free B) FRH2 fx2 L A regs2 mem2 md r 24 b _ Hfrm2 G2_10 Hcp2 (ex_intro _ pr (conj Ipr Apr)) HR).
intros fx3 L3 A3 regs3 mem3 md3 p1 l1 l2 Hfk3 PRS3 HMR3 HWF3 Hbd3 E1 E2 Hpa1 HR3 Hfs1 Hadr1 Hvm1 H23 B23 S3.
unfold f_at. cbn [s_fx s_regs s_mem s_md]. rewrite G2_1, G1_1.
assert (Ipb3 : In (pb, 48) (user_blocks A3)) by (apply (split_keep L A A3 l1 l2 p1 24 r pb 48 E1 E2 Hpa1 Ipb); rewrite Apb; lia).
assert (Ipd3 : In (pd, n) (user_blocks A3)) by (apply (split_keep L A A3 l1 l2 p1 24 r pd n E1 E2 Hpa1 Ipd); rewrite Apd; lia).
assert (Apb3 : ptr_addr L3 pb = bf) by (rewrite (Hadr1 pb 48 Ipb Ipb3); exact Apb).
assert (Apd3 : ptr_addr L3 pd = d) by (rewrite (Hadr1 pd n Ipd Ipd3); exact Apd).
destruct (mr_model B MR LAWS _ _ _ _ HMR3) as (Hh3 & Hlz3 & _).
assert (G3_8 : getr regs3 8 = Z_to_bv 64 bf).
{ rewrite (prs_lit regs2 regs3 8 8%bv PRS3 ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)), G2_8. exact G1_8. }
assert (Eb3 : bv_unsigned (getr regs3 8) = bf) by (rewrite G3_8; apply U64g; lia).
assert (BB3 : forall i, 0 <= i < 48 -> mbyte zsegs mem3 (bf + i) = mbyte zsegs mem (bf + i)).
{ intros i Hi. rewrite <- Apb. rewrite (B23 pb 48 i Ipb Ipb3 Hi). rewrite Apb.
  rewrite (proj1 (E12 (bf + i) ltac:(lia) ltac:(lia))). exact (proj1 (E01 (bf + i) ltac:(lia) ltac:(lia))). }
(* (2) refcount, the indirect call *)
eapply SR_bind.
{ apply (@bu2_SR fx3 regs3 mem3 md3 d oq (proj1 Hfk3) Hh3 Hlz3).
  - rewrite Eb3. lia.
  - rewrite Eb3. exact Hb16.
  - lia.
  - exact Hoq.
  - rewrite Eb3. intros y Hy. replace y with (ptr_addr L3 pb + (y - bf)) by lia.
    exact (user_writable API L3 A3 mem3 md3 pb 48 (y - bf) HMR3 Ipb3 ltac:(lia)).
  - rewrite Eb3. mvb BB3 bf. exact (C0 k Hk).
  - rewrite Eb3. mvb BB3 bf. exact (C16 k Hk).
  - rewrite Eb3. mvb BB3 bf. exact (C24 k Hk).
  - rewrite Eb3. mvb BB3 bf. exact (C32 k Hk).
  - rewrite Eb3. mvb BB3 bf. exact (C44 k Hk). }
intros c4 (fx4 & regs4 & mem4 & -> & Hfrm4 & Hfx4 & G4_1 & G4_2 & G4_8 & G4_9 & G4_10 & G4_11 & GC4 & Fm4 & Wb4).
rewrite Eb3 in Fm4, Wb4.
(* av_buffer_default_free *)
eapply SR_bind. { exact (@df_SR native_image_ctx fx4 regs4 mem4 md3 Hfrm4 Hh3 Hlz3). }
intros c5 (fx5 & regs5 & mem5 & -> & Hfrm5 & Hfx5 & G5_1 & G5_2 & G5_8 & G5_9 & G5_10 & GC5 & Fm5).
assert (SP3 : spZ regs3 = sp - 32).
{ unfold spZ. rewrite (prs_lit regs2 regs3 2 2%bv PRS3 ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)). exact SP2. }
assert (SP5 : spZ regs5 = sp - 32) by (unfold spZ; rewrite G5_2, G4_2; exact SP3).
assert (E35 : forall y, 0 <= y < 2 ^ 64 -> ~ (bf <= y < bf + 48) -> eqv mem3 mem5 y).
{ intros y Hy Hn'. apply eqv_w. rewrite Fm5. apply Fm4. rewrite U64g by lia. exact Hn'. }
assert (HMR5 : MR L3 A3 mem5 md3).
{ apply (MR_after API AX L3 A3 mem3 mem5 md3 (fun y => bf <= y < bf + 48) HMR3); [intros y; lia | | |].
  - intros x Hx. rewrite Fm5. apply Fm4. exact Hx.
  - intros y Hy. rewrite <- Apb3 in Hy.
    destruct (mr_blocks B MR LAWS L3 A3 mem3 md3 pb 48 (y - ptr_addr L3 pb) HMR3 Ipb3 ltac:(lia)) as (_ & _ & _ & Hno).
    replace (ptr_addr L3 pb + (y - ptr_addr L3 pb)) with y in Hno by lia. exact Hno.
  - intros y Hy _. apply (proj1 (proj2 (eqv_w mem4 mem5 y (Fm5 _)))). apply Wb4. exact Hy. }
assert (Hcp5 : call_pre_k B MR ALLOC_STACK L3 A3 regs5 mem5 md3).
{ apply (next_pre API ALLOC_STACK L3 A3 regs5 mem5 md3 HMR5 HWF3 Hbd3 (init_done_of_block A3 (pb, 48) HWF3 Ipb3)).
  - rewrite G5_1, G4_1. unfold Hoare.ret_ok. apply bv_eq. vm_compute. reflexivity.
  - rewrite SP5. exact M16.
  - rewrite SP5. unfold ALLOC_STACK. lia.
  - rewrite SP5. lia.
  - intros x Hx. assert (Hx2 : scratch_k B ALLOC_STACK regs2 x) by (unfold scratch_k in Hx |- *; rewrite SP5 in Hx; rewrite SP2; exact Hx).
    unfold scratch_k in Hx. rewrite SP5 in Hx. unfold ALLOC_STACK in Hx.
    assert (Nb : ~ (bf <= x < bf + 48)).
    { intros Q. destruct Hx as [Hs|Hs]; [lia|]. apply (NE pb 48 x Ipb); [rewrite Apb; exact Q | exact Hs]. }
    apply (proj1 (proj2 (E35 x ltac:(lia) Nb))). exact (S3 x Hx2).
  - exact (eq_trans (GC5 4%nat ltac:(cbn; tauto)) (eq_trans (GC4 4%nat ltac:(cbn; tauto)) (eq_trans (pres_rest regs2 regs3 PRS3 4%nat ltac:(cbn; tauto))
            (eq_trans (GC2 4%nat ltac:(cbn; tauto)) (eq_trans (GC1 4%nat ltac:(cbn; tauto)) Htp))))). }
assert (G5d : getr regs5 10 = Z_to_bv 64 d) by (rewrite G5_10; exact G4_11).
change (mkCfg (@mkst fx5 regs5 (Z_to_bv 64 AVF) mem5 (seg_rom zsegs)) md3) with (f_entry AVF (FS fx5 L3 A3 regs5 mem5 md3)).
apply (free_call API AX AVF AFH fx5 L3 A3 regs5 mem5 md3 d n (rb_free b 24) _ Hfrm5 G5d Hcp5 (ex_intro _ pd (conj Ipd3 Apd3)) HR3).
intros fx6 L6 A6 regs6 mem6 md6 p2 l3 l4 Hfk6 PRS6 HMR6 HWF6 Hbd6 E3 E4 Hpa2 HR6 Hfs2 Hadr2 Hvm2 H56 B56 S6.
unfold f_at. cbn [s_fx s_regs s_mem s_md]. rewrite G5_1, G4_1.
assert (Ipb6 : In (pb, 48) (user_blocks A6)) by (apply (split_keep L3 A3 A6 l3 l4 p2 n d pb 48 E3 E4 Hpa2 Ipb3); rewrite Apb3; lia).
assert (Apb6 : ptr_addr L6 pb = bf) by (rewrite (Hadr2 pb 48 Ipb3 Ipb6); exact Apb3).
destruct (mr_model B MR LAWS _ _ _ _ HMR6) as (Hh6 & Hlz6 & _).
assert (SP6 : spZ regs6 = sp - 32).
{ unfold spZ. rewrite (prs_lit regs5 regs6 2 2%bv PRS6 ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)). exact SP5. }
assert (G6_9 : getr regs6 9 = Z_to_bv 64 0).
{ rewrite (prs_lit regs5 regs6 9 9%bv PRS6 ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)), G5_9. exact G4_9. }
assert (NS2 : forall y, ~ scratch_k B 8224 regs y -> ~ scratch_k B ALLOC_STACK regs2 y).
{ intros y Hn' Hs. apply Hn'. unfold scratch_k in Hs |- *. rewrite SP2 in Hs. unfold ALLOC_STACK in Hs. fold sp. lia. }
assert (NS5 : forall y, ~ scratch_k B 8224 regs y -> ~ scratch_k B ALLOC_STACK regs5 y).
{ intros y Hn' Hs. apply Hn'. unfold scratch_k in Hs |- *. rewrite SP5 in Hs. unfold ALLOC_STACK in Hs. fold sp. lia. }
assert (NSF2 : forall y, sp - 32 <= y < sp -> ~ scratch_k B ALLOC_STACK regs2 y).
{ intros y Hy Hs. unfold scratch_k in Hs. rewrite SP2 in Hs. unfold ALLOC_STACK in Hs. lia. }
assert (NSF5 : forall y, sp - 32 <= y < sp -> ~ scratch_k B ALLOC_STACK regs5 y).
{ intros y Hy Hs. unfold scratch_k in Hs. rewrite SP5 in Hs. unfold ALLOC_STACK in Hs. lia. }
assert (EF : forall y, sp - 32 <= y < sp -> eqv mem1 mem6 y).
{ intros y Hy. assert (Hy0 : 0 <= y < 2 ^ 64) by lia. assert (Hyc : alloc_ceiling <= y < 2 ^ 64) by lia.
  refine (eqv_trans _ _ _ _ (E12 y Hy0 ltac:(lia)) (eqv_trans _ _ _ _ _ (eqv_trans _ _ _ _ (E35 y Hy0 ltac:(lia)) _))).
  - apply (H23 y (or_introl Hyc) (high_not_owned API L A mem md y HMR0 ltac:(lia)) (high_not_owned API L3 A3 mem3 md3 y HMR3 ltac:(lia)) (NSF2 y Hy)). lia.
  - apply (H56 y (or_introl Hyc) (high_not_owned API L3 A3 mem3 md3 y HMR3 ltac:(lia)) (high_not_owned API L6 A6 mem6 md6 y HMR6 ltac:(lia)) (NSF5 y Hy)). lia. }
(* (3) the frame popped, tail jump av_free(buf) *)
eapply SR_bind.
{ apply (@bu3_SR fx6 regs6 mem6 md6 (bv_unsigned (getr regs 9)) (bv_unsigned (getr regs 8)) (bv_unsigned (getr regs 1)) (proj1 Hfk6) Hh6 Hlz6).
  - rewrite SP6. split; [exact M16 | lia].
  - exact G6_9.
  - apply U5.
  - apply U5.
  - apply U5.
  - rewrite SP6. replace (sp - 32 + 8) with (sp - 24) by lia. apply (wm_eqv mem1 mem6 (sp - 24) _); [intros x Hx; apply EF; lia | exact S1w].
  - rewrite SP6. replace (sp - 32 + 16) with (sp - 16) by lia. apply (wm_eqv mem1 mem6 (sp - 16) _); [intros x Hx; apply EF; lia | exact S0w].
  - rewrite SP6. replace (sp - 32 + 24) with (sp - 8) by lia. apply (wm_eqv mem1 mem6 (sp - 8) _); [intros x Hx; apply EF; lia | exact RAw]. }
intros c7 (fx7 & regs7 & mem7 & -> & Fm7 & Hfrm7 & Hfx7 & G7_1 & G7_2 & G7_8 & G7_9 & G7_10 & GC7).
rewrite SP6 in G7_2.
assert (G7r1 : getr regs7 1 = getr regs 1) by (rewrite G7_1; apply Z_to_bv_bv_unsigned).
assert (G7r2 : getr regs7 2 = getr regs 2) by (rewrite G7_2; replace (sp - 32 + 32) with sp by lia; apply Z_to_bv_bv_unsigned).
assert (G7r8 : getr regs7 8 = getr regs 8) by (rewrite G7_8; apply Z_to_bv_bv_unsigned).
assert (G7r9 : getr regs7 9 = getr regs 9) by (rewrite G7_9; apply Z_to_bv_bv_unsigned).
assert (GC7' : forall i, In i callee_rest -> getr regs7 (nat_to_reg i) = getr regs (nat_to_reg i)).
{ intros i Hi. rewrite (GC7 i Hi), (pres_rest regs5 regs6 PRS6 i Hi), (GC5 i Hi), (GC4 i Hi), (pres_rest regs2 regs3 PRS3 i Hi), (GC2 i Hi). exact (GC1 i Hi). }
assert (PR7 : regs_preserved regs regs7) by exact (pres_intro regs regs7 G7r2 G7r8 G7r9 GC7').
assert (SP7 : spZ regs7 = sp) by (unfold spZ; rewrite G7r2; reflexivity).
assert (E67 : forall y, eqv mem6 mem7 y) by (intros y; apply eqv_w; apply Fm7).
assert (HMR7 : MR L6 A6 mem7 md6).
{ apply (MR_after API AX L6 A6 mem6 mem7 md6 (fun _ => False) HMR6); [intros y; right; tauto | intros x _; apply Fm7 | intros y [] | intros y []]. }
assert (Hcp7 : call_pre_k B MR ALLOC_STACK L6 A6 regs7 mem7 md6).
{ apply (next_pre API ALLOC_STACK L6 A6 regs7 mem7 md6 HMR7 HWF6 Hbd6 (init_done_of_block A6 (pb, 48) HWF6 Ipb6)).
  - rewrite G7r1. exact Hret.
  - rewrite SP7. exact Hal.
  - rewrite SP7. unfold ALLOC_STACK. lia.
  - rewrite SP7. exact Hsp63.
  - intros x Hx. apply (proj1 (proj2 (E67 x))). unfold scratch_k in Hx. rewrite SP7 in Hx. unfold ALLOC_STACK in Hx.
    destruct Hx as [Hs|Hs].
    + destruct (Z_lt_dec x (sp - 32)) as [Hl|Hg].
      * apply S6. left. rewrite SP5. unfold ALLOC_STACK. lia.
      * apply (proj1 (proj2 (EF x ltac:(lia)))). apply Wf1. lia.
    + apply S6. right. exact Hs.
  - exact (eq_trans (GC7' 4%nat ltac:(cbn; tauto)) Htp). }
assert (G7b : getr regs7 10 = Z_to_bv 64 bf).
{ rewrite G7_10, (prs_lit regs5 regs6 8 8%bv PRS6 ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)), G5_8, G4_8. exact G3_8. }
change (mkCfg (@mkst fx7 regs7 (Z_to_bv 64 AVF) mem7 (seg_rom zsegs)) md6) with (f_entry AVF (FS fx7 L6 A6 regs7 mem7 md6)).
apply (free_call API AX AVF AFH fx7 L6 A6 regs7 mem7 md6 bf 48 (rb_free (rb_free b 24) n) _ Hfrm7 G7b Hcp7 (ex_intro _ pb (conj Ipb6 Apb6)) HR6).
intros fx8 L8 A8 regs8 mem8 md8 p3 l5 l6 Hfk8 PRS8 HMR8 HWF8 Hbd8 E5 E6 Hpa3 HR8 Hfs3 Hadr3 Hvm3 H78 B78 S8.
(* the result *)
assert (Sub3 : forall q k, In (q, k) (user_blocks A3) -> In (q, k) (user_blocks A)) by (intros q k; exact (split_sub A A3 l1 l2 p1 24 q k E1 E2)).
assert (Sub6 : forall q k, In (q, k) (user_blocks A6) -> In (q, k) (user_blocks A3)) by (intros q k; exact (split_sub A3 A6 l3 l4 p2 n q k E3 E4)).
assert (Sub8 : forall q k, In (q, k) (user_blocks A8) -> In (q, k) (user_blocks A6)) by (intros q k; exact (split_sub A6 A8 l5 l6 p3 48 q k E5 E6)).
assert (NS7 : forall y, ~ scratch_k B 8224 regs y -> ~ scratch_k B ALLOC_STACK regs7 y).
{ intros y Hn' Hs. apply Hn'. unfold scratch_k in Hs |- *. rewrite SP7 in Hs. unfold ALLOC_STACK in Hs. fold sp. lia. }
(* memory from mem2 (after av_freep) to the end *)
assert (HI2 : forall y, (alloc_ceiling <= y < 2 ^ 64 \/ in_img B y) -> ~ owned B L A y -> ~ owned B L8 A8 y -> (in_img B y -> ~ ctxX y) ->
   ~ scratch_k B 8224 regs y -> ~ (r <= y < r + 24) -> ~ (bf <= y < bf + 48) -> ~ (d <= y < d + n) -> eqv mem2 mem8 y).
{ intros y Hy N1 N8 Nx Ns Nr Nb Ndd.
  assert (Hy0 : 0 <= y < 2 ^ 64) by (destruct Hy as [Hy|Hy]; [lia | pose proof (img_rng y Hy); lia]).
  pose proof (mid_not_owned API AX L A L3 A3 mem3 md3 y HMR3 Hy N1 Nx) as N3.
  pose proof (mid_not_owned API AX L A L6 A6 mem6 md6 y HMR6 Hy N1 Nx) as N6.
  exact (eqv_trans _ _ _ _ (H23 y Hy N1 N3 (NS2 y Ns) Nr) (eqv_trans _ _ _ _ (E35 y Hy0 Nb) (eqv_trans _ _ _ _ (H56 y Hy N3 N6 (NS5 y Ns) Ndd)
          (eqv_trans _ _ _ _ (E67 y) (H78 y Hy N6 N8 (NS7 y Ns) Nb))))). }
assert (BL2 : forall q k i, In (q, k) (user_blocks A) -> In (q, k) (user_blocks A8) -> 0 <= i < k -> ~ (bf <= ptr_addr L q + i < bf + 48) ->
   mbyte zsegs mem8 (ptr_addr L q + i) = mbyte zsegs mem2 (ptr_addr L q + i)).
{ intros q k i Hq Hq8 Hi Nb. pose proof (Sub8 q k Hq8) as Hq6. pose proof (Sub6 q k Hq6) as Hq3.
  pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR0 Hq) as [Rq1 Rq2].
  pose proof (Hadr1 q k Hq Hq3) as A3q. pose proof (Hadr2 q k Hq3 Hq6) as A6q.
  pose proof (B78 q k i Hq6 Hq8 Hi) as T1. rewrite A6q, A3q in T1. rewrite T1.
  rewrite (proj1 (E67 (ptr_addr L q + i))).
  pose proof (B56 q k i Hq3 Hq6 Hi) as T2. rewrite A3q in T2. rewrite T2.
  rewrite (proj1 (E35 (ptr_addr L q + i) ltac:(lia) Nb)).
  exact (B23 q k i Hq Hq3 Hi). }
apply SR_ret. exists (FS fx8 L8 A8 regs8 mem8 md8). left. split; [unfold f_at; cbn [s_regs]; rewrite G7r1; reflexivity|].
split; [split; [split|split; [|exact HMR8]]|].
{ exact (proj1 Hfk8). }
{ intros q. cbn [s_fx]. exact (eq_trans (proj2 Hfk8 q) (eq_trans (Hfx7 q) (eq_trans (proj2 Hfk6 q) (eq_trans (Hfx5 q) (eq_trans (Hfx4 q) (eq_trans (proj2 Hfk3 q) (eq_trans (Hfx2 q) (Hfx1 q)))))))). }
{ intros k Hk. exact (eq_trans (PRS8 k Hk) (PR7 k Hk)). }
split.
{ intros x Hx. cbn [s_regs s_mem sc_stk S_buffer_unref1] in Hx |- *. unfold scratch_k in Hx. fold sp in Hx.
  destruct Hx as [Hs|Hs]; [|apply S8; right; exact Hs].
  destruct (Z_lt_dec x (sp - 8192)) as [Hl|Hg]; [|apply S8; left; rewrite SP7; unfold ALLOC_STACK; lia].
  assert (Hxc : alloc_ceiling <= x < 2 ^ 64) by lia.
  assert (Ns7 : ~ scratch_k B ALLOC_STACK regs7 x) by (unfold scratch_k; rewrite SP7; unfold ALLOC_STACK; lia).
  apply (proj1 (proj2 (H78 x (or_introl Hxc) (high_not_owned API L6 A6 mem6 md6 x HMR6 ltac:(lia)) (high_not_owned API L8 A8 mem8 md8 x HMR8 ltac:(lia)) Ns7 ltac:(lia)))).
  apply (proj1 (proj2 (E67 x))). apply S6. left. rewrite SP5. unfold ALLOC_STACK. lia. }
exists (HS L8 A8 (view 8224 regs mem mem8) md8). split; [apply view_off|].
cbn [h_L h_A h_mem h_md hs s_L s_A s_mem s_md s_regs sc_ret S_buffer_unref1].
assert (Ip2 : In (p2, n) (user_blocks A3)) by (rewrite E3; apply in_or_app; right; left; reflexivity).
assert (Ip3 : In (p3, 48) (user_blocks A6)) by (rewrite E5; apply in_or_app; right; left; reflexivity).
exists p1, p2, p3.
split; [exact (fc_cons _ _ _ _ _ _ Hfs1 (fc_cons _ _ _ _ _ _ Hfs2 (fc_cons _ _ _ _ _ _ Hfs3 (fc_nil _))))|].
split; [exact Hpa1|].
split; [rewrite <- (Hadr1 p2 n (Sub3 _ _ Ip2) Ip2); exact Hpa2|].
split; [rewrite <- (Hadr1 p3 48 (Sub3 _ _ (Sub6 _ _ Ip3)) (Sub6 _ _ Ip3)), <- (Hadr2 p3 48 (Sub6 _ _ Ip3) Ip3); exact Hpa3|].
split; [intros q k Hq; exact (Sub3 _ _ (Sub6 _ _ (Sub8 _ _ Hq)))|].
split.
{ pose proof (split_len (user_blocks A3) (user_blocks A) l1 l2 (p1, 24) E1 E2) as T1.
  pose proof (split_len (user_blocks A6) (user_blocks A3) l3 l4 (p2, n) E3 E4) as T2.
  pose proof (split_len (user_blocks A8) (user_blocks A6) l5 l6 (p3, 48) E5 E6) as T3. lia. }
split; [exact HR8|].
assert (Hfp' : forall y, a <= y < a + 8 -> ~ scratch_k B 8224 regs y) by (intros y Hy; exact (Hfp y Hy)).
split.
- apply view_hframe_nl; [exact HWF8 | exact Hbd8 | | | | |].
  + intros q k Hq Hq8. pose proof (Sub8 q k Hq8) as Hq6. pose proof (Sub6 q k Hq6) as Hq3.
    rewrite (Hadr3 q k Hq6 Hq8), (Hadr2 q k Hq3 Hq6). exact (Hadr1 q k Hq Hq3).
  + destruct Hvm1 as [v1 Ev1]. destruct Hvm2 as [v2 Ev2]. destruct Hvm3 as [v3 Ev3]. exists v3. rewrite Ev3, Ev2, Ev1. reflexivity.
  + intros y Hy N1 N8 Nx Nfp Ns.
    assert (Hy0 : 0 <= y < 2 ^ 64) by (destruct Hy as [Hy|Hy]; [lia | pose proof (img_rng y Hy); lia]).
    assert (Nf : ~ (sp - 32 <= y < sp)) by (intros Q; apply Ns; left; fold sp; lia).
    refine (eqv_trans _ _ _ _ (E01 y Hy0 Nf) (eqv_trans _ _ _ _ (E12 y Hy0 (fun Q => Nfp (or_introl Q))) _)).
    exact (HI2 y Hy N1 N8 (fun _ => Nx) Ns (fun Q => Nfp (or_intror (or_introl Q))) (fun Q => Nfp (or_intror (or_intror (or_introl Q)))) (fun Q => Nfp (or_intror (or_intror (or_intror Q))))).
  + intros q k i Hq Hq8 Hi Nfp Ns Hrng.
    pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR0 Hq) as [Rq1 Rq2].
    assert (Nf : ~ (sp - 32 <= ptr_addr L q + i < sp)) by (clear - Rq2 Hi Hceil; lia).
    exact (eq_trans (BL2 q k i Hq Hq8 Hi (fun Q => Nfp (or_intror (or_intror (or_introl Q))))) (eq_trans (proj1 (E12 (ptr_addr L q + i) Hrng (fun Q => Nfp (or_introl Q)))) (proj1 (E01 (ptr_addr L q + i) Hrng Nf)))).
  + intros q k Hq. cbn [s_L s_A] in Hq |- *. pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR0 Hq) as [Rq1 Rq2]. pose proof YM05.alloc_ceiling_lt as ALT. clear - Rq1 Rq2 ALT. split; lia.
- unfold h8, fld8. cbn [h_mem]. intros k Hk. rewrite le_byte0.
  assert (Hk8 : 0 <= Z.of_nat k < 8) by lia.
  assert (Hns : ~ scratch_k B 8224 regs (a + Z.of_nat k)) by (apply Hfp'; lia).
  refine (eq_trans (proj1 (view_out 8224 regs mem mem8 (a + Z.of_nat k) ltac:(lia) Hns)) _).
  refine (eq_trans _ (Zc2 (Z.of_nat k) Hk8)).
  destruct Hcell as [Hc|(q & kq & Hq & Q1 & Q2)].
  + assert (Hc' : alloc_ceiling <= a + Z.of_nat k < 2 ^ 64) by lia.
    assert (Nx' : in_img B (a + Z.of_nat k) -> ~ ctxX (a + Z.of_nat k)) by (intros Hi _; pose proof (img_rng _ Hi); clear - Hc' ACV H; lia).
    assert (No1 : ~ owned B L A (a + Z.of_nat k)) by (apply (high_not_owned API L A mem md (a + Z.of_nat k) HMR0); clear - Hc'; lia).
    assert (No8 : ~ owned B L8 A8 (a + Z.of_nat k)) by (apply (high_not_owned API L8 A8 mem8 md8 (a + Z.of_nat k) HMR8); clear - Hc'; lia).
    apply (proj1 (HI2 (a + Z.of_nat k) (or_introl Hc') No1 No8 Nx' Hns ltac:(clear - Hc' Rr2; lia) ltac:(clear - Hc' Rb2; lia) ltac:(clear - Hc' Rd2; lia))).
  + pose proof (mr_blocks_range B MR LAWS L A mem md q kq HMR0 Hq) as [Rq1 Rq2].
    assert (Ne1 : (q, kq) <> (pr, 24)) by (intros Eq; injection Eq as -> ->; rewrite Apr in Q1, Q2; lia).
    assert (Ne2 : (q, kq) <> (pb, 48)) by (intros Eq; injection Eq as -> ->; rewrite Apb in Q1, Q2; lia).
    assert (Ne3 : (q, kq) <> (pd, n)) by (intros Eq; injection Eq as -> ->; rewrite Apd in Q1, Q2; lia).
    pose proof (blk_disj API L A mem md pr 24 q kq HMR0 Ipr Hq Ne1) as K1. rewrite Apr in K1.
    pose proof (blk_disj API L A mem md pb 48 q kq HMR0 Ipb Hq Ne2) as K2. rewrite Apb in K2.
    pose proof (blk_disj API L A mem md pd n q kq HMR0 Ipd Hq Ne3) as K3. rewrite Apd in K3.
    assert (Hq3 : In (q, kq) (user_blocks A3)) by (apply (split_keep L A A3 l1 l2 p1 24 r q kq E1 E2 Hpa1 Hq); lia).
    assert (Hq6 : In (q, kq) (user_blocks A6)) by (apply (split_keep L3 A3 A6 l3 l4 p2 n d q kq E3 E4 Hpa2 Hq3); rewrite (Hadr1 q kq Hq Hq3); lia).
    assert (Hq8 : In (q, kq) (user_blocks A8)) by (apply (split_keep L6 A6 A8 l5 l6 p3 48 bf q kq E5 E6 Hpa3 Hq6); rewrite (Hadr2 q kq Hq3 Hq6), (Hadr1 q kq Hq Hq3); lia).
    replace (a + Z.of_nat k) with (ptr_addr L q + (a + Z.of_nat k - ptr_addr L q)) by lia.
    apply (BL2 q kq (a + Z.of_nat k - ptr_addr L q) Hq Hq8 ltac:(lia)).
    replace (ptr_addr L q + (a + Z.of_nat k - ptr_addr L q)) with (a + Z.of_nat k) by lia. lia.
Qed.
End d.
End NativeWorldImage.
Print Assumptions av_buffer_unref1_holds.
