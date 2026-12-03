(* Experiment 7: ExtBNe's loop rule (hint renaming + NE narrowing) with the frame condition: from the invariant,
   the machine reaches an exit with memory unchanged outside the invariant's regions and extent regions, provided
   their atoms are loop parameters (sk_in) and lie below the floor (sk_lt). *)
From Stdlib Require Import ZArith NArith List Lia Bool Wf_nat.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem.
From ProofKit.Reusable Require Import
  YK11 YK0h YK0i YP0m YP0e YP09 YP02 YP0l YP0k YP03 YP06.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import FStep.
From Exp Require Import StepX LoopCov LoopX ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBWin ExtBLoop ExtBHint ExtBNe ExtBFrame.
Import ListNotations.
Open Scope Z_scope.

Section lc. Context {fx : FPState}.
Variable segs : list Segment.
Variable tbl : ctable.
Hypothesis Htbl : table_ok segs tbl.

Theorem loop_sound_bhn_frame : forall h n k ls exits, loop_check_bhn segs tbl h n k ls = Some exits ->
  sk_lt (bx_fl (lsb_inv ls)) (skB (lsb_inv ls)) (xbB (lsb_inv ls)) = true ->
  sk_in (lsb_params ls) (skB (lsb_inv ls)) (xbB (lsb_inv ls)) = true ->
  forall E ms, st_okB segs E (lsb_inv ls) ms ->
  exists L ms' E', In L exits /\ msteps segs ms ms' /\ st_okB segs E' L ms'
    /\ (forall n, In n (lsb_params ls) -> ew E' n = ew E n) /\ ed E' = ed E
    /\ skB L = skB (lsb_inv ls) /\ xbB L = xbB (lsb_inv ls)
    /\ frameS E (skB (lsb_inv ls)) (xbB (lsb_inv ls)) (ms_mem ms) (ms_mem ms').
Proof.
intros h nn kk ls exits Hck Hlt Hin. unfold loop_check_bhn in Hck.
set (P := lsb_inv ls) in *. set (pc := ss_pc (bss P)) in *. set (stops := pc :: lsb_stops ls) in *.
destruct (forallb (fun n => Nat.ltb n (bx_fl P)) (lsb_params ls) && bmeas_lt (bx_fl P) (lsb_meas ls)) eqn:Hpre; [|discriminate].
apply andb_prop in Hpre as [Hps Hml]. rewrite forallb_forall in Hps.
destruct (exploreB segs tbl (lsb_fuel ls) stops (lsb_depth ls) P) as [leaves|] eqn:Hex; [|discriminate].
destruct (forallb _ leaves) eqn:Hall; [|discriminate]. injection Hck as <-. rewrite forallb_forall in Hall.
assert (Hind : forall n E ms, brank E (lsb_meas ls) = n -> st_okB segs E P ms ->
  exists L ms' E', In L (List.filter (fun L => negb (Z.eqb (ss_pc (bss L)) pc)) leaves) /\ msteps segs ms ms'
    /\ st_okB segs E' L ms' /\ (forall n, In n (lsb_params ls) -> ew E' n = ew E n) /\ ed E' = ed E
    /\ skB L = skB P /\ xbB L = xbB P /\ frameS E (skB P) (xbB P) (ms_mem ms) (ms_mem ms')).
{ intros n. induction n as [n IH] using (well_founded_induction lt_wf). intros E ms Hn HS.
  destruct (exploreB_frame segs tbl Htbl _ _ _ P leaves E ms Hex HS Hlt)
    as (L & ms1 & E1 & HL & Hm1 & HS1 & HA1 & _ & Hsk1 & Hxb1 & Hfr1).
  assert (Hpar1 : forall p, In p (lsb_params ls) -> ew E1 p = ew E p).
  { intros p Hp. apply (proj1 HA1). apply Nat.ltb_lt. exact (Hps p Hp). }
  pose proof (Hall L HL) as HLok.
  destruct (Z.eqb (ss_pc (bss L)) pc) eqn:Hpc.
  - unfold back_okBH in HLok. apply andb_prop in HLok as [Hcov Hdec].
    set (L' := narrowB nn kk L) in *.
    pose proof (narrowB_ok segs E1 L ms1 nn kk HS1) as HS1'. fold L' in HS1'.
    set (s := h ++ mk_ren (lsb_params ls) (bss P) (bss L')) in *.
    destruct (bcovers_sound segs _ s P L' E1 ms1 Hcov HS1') as (HP & Hpar & Hed).
    pose proof HS1' as (((_ & _ & _ & _ & _ & _ & _ & _ & HG) & (HF & _)) & _).
    pose proof (bmeas_dec_sound E1 _ _ s (lsb_meas ls) HG (lf_all_ok E1 _ _ HG HF) Hdec) as Hlt'.
    rewrite (brank_agree _ E E1 _ HA1 Hml) in Hlt'.
    destruct (IH (brank (renv E1 s) (lsb_meas ls)) ltac:(lia) (renv E1 s) ms1 eq_refl HP)
      as (L2 & ms2 & E2 & HL2 & Hm2 & HS2 & Hpar2 & Hed2 & Hsk2 & Hxb2 & Hfr2).
    exists L2, ms2, E2. split; [exact HL2|]. split; [eapply msteps_trans; eauto|]. split; [exact HS2|].
    split; [intros x Hx; rewrite (Hpar2 x Hx), (Hpar x Hx); exact (Hpar1 x Hx) | ].
    split; [rewrite Hed2, Hed; exact (proj2 HA1)|]. split; [exact Hsk2|]. split; [exact Hxb2|].
    apply (frameS_trans _ _ _ _ _ _ Hfr1).
    apply (frameS_params (lsb_params ls) E (renv E1 s) _ _ _ _); [| exact Hin | exact Hfr2].
    intros x Hx. rewrite (Hpar x Hx). exact (Hpar1 x Hx).
  - exists L, ms1, E1. split; [apply filter_In; split; [exact HL | rewrite Hpc; reflexivity]|].
    split; [exact Hm1|]. split; [exact HS1|]. split; [exact Hpar1|]. split; [exact (proj2 HA1)|].
    split; [exact Hsk1|]. split; [exact Hxb1 | exact Hfr1]. }
intros E ms HS. exact (Hind _ E ms eq_refl HS).
Qed.
End lc.
Print Assumptions loop_sound_bhn_frame.
