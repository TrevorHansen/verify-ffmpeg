(* SCRATCH (runs/zero12v-pipe2, job zero12v-pipe2 / B155; PLAYBOOK rule 9: counts only once Dune-built).
   ZERO12V's coverage partition of harness inputs (runs/zero12v-pipeline-plan-ij1/REPORT.md, "Class plan and
   coverage"), stated over the trailer values as parameters: n = payload length, w / h / b = the signed 32-bit
   trailer width / height / bits_per_coded_sample (meaningful only for n > 1024), and the harness's dimension test
   `dims_pass` as a parameter (AURA2 instantiates it with Aura2HI.dims_pass over trailer_w / trailer_h; the binding
   of these parameters to the payload bytes and the class-to-start-state equalities are composition work, not here).
   Model: runs/aura2-walks3-root/theories/Composition/Aura2Coverage.v (classes of Aura2Classes.v).
   ZERO12V's decode_init rejects nothing (runs/zero12v-pipe1/PROGRESS.md section 3), so unlike AURA2 there is no
   init-failure condition anywhere: C_open is exactly "the library open succeeds".
   Pure logic and arithmetic; `classic` decides dims_pass (as in AURA2's large_cover). *)
From Stdlib Require Import ZArith Lia Classical_Prop.
Open Scope Z_scope.

Section Z12Coverage.
Variable dims_pass : Z -> Z -> Prop.

Definition C_small (n : Z) : Prop := 0 <= n <= 1024.
Definition C_zeroed (n w h b : Z) : Prop := 1024 < n /\ ~ dims_pass w h /\ 0 <= b.
Definition C_openfail_dims (n w h b : Z) : Prop := 1024 < n /\ dims_pass w h /\ 2 ^ 24 < w * h.
Definition C_openfail_bpcs (n w h b : Z) : Prop := 1024 < n /\ b < 0 /\ ~ (dims_pass w h /\ 2 ^ 24 < w * h).
Definition C_open (n w h b : Z) : Prop := 1024 < n /\ dims_pass w h /\ w * h <= 2 ^ 24 /\ 0 <= b.

Definition exactly_one5 (a b c d e : Prop) : Prop :=
  (a \/ b \/ c \/ d \/ e) /\
  ~ (a /\ b) /\ ~ (a /\ c) /\ ~ (a /\ d) /\ ~ (a /\ e) /\
  ~ (b /\ c) /\ ~ (b /\ d) /\ ~ (b /\ e) /\ ~ (c /\ d) /\ ~ (c /\ e) /\ ~ (d /\ e).
Definition exactly_one2 (a b : Prop) : Prop := (a \/ b) /\ ~ (a /\ b).
Definition exactly_one3 (a b c : Prop) : Prop := (a \/ b \/ c) /\ ~ (a /\ b) /\ ~ (a /\ c) /\ ~ (b /\ c).

Definition R_main (n : Z) : Prop := 1025 <= n <= 268435449.
Definition R_tail (n : Z) : Prop := 268435450 <= n <= 268435455.

Lemma z12_large_cover : forall n w h b, 1024 < n ->
  C_zeroed n w h b \/ C_openfail_dims n w h b \/ C_openfail_bpcs n w h b \/ C_open n w h b.
Proof.
intros n w h b Hn. unfold C_zeroed, C_openfail_dims, C_openfail_bpcs, C_open.
destruct (classic (dims_pass w h)) as [D|D];
destruct (Z_lt_le_dec (2 ^ 24) (w * h)) as [M|M];
destruct (Z_lt_le_dec b 0) as [B|B]; tauto.
Qed.

Lemma z12_partition : forall n w h b, 0 <= n < 2 ^ 28 ->
  exactly_one5 (C_small n) (C_zeroed n w h b) (C_openfail_dims n w h b) (C_openfail_bpcs n w h b)
    (C_open n w h b).
Proof.
intros n w h b R. unfold exactly_one5, C_small.
split.
- destruct (Z_le_gt_dec n 1024) as [S|L].
  + left. clear - R S. lia.
  + right. apply z12_large_cover. clear - L. lia.
- unfold C_zeroed, C_openfail_dims, C_openfail_bpcs, C_open.
  set (x := w * h) in *.
  split; [intros [[_ S] [L _]]; clear - S L; lia|].
  split; [intros [[_ S] [L _]]; clear - S L; lia|].
  split; [intros [[_ S] [L _]]; clear - S L; lia|].
  split; [intros [[_ S] [L _]]; clear - S L; lia|].
  split; [intros [[_ [ND _]] [_ [D _]]]; exact (ND D)|].
  split; [intros [[_ [_ B]] [_ [B' _]]]; clear - B B'; lia|].
  split; [intros [[_ [ND _]] [_ [D _]]]; exact (ND D)|].
  split; [intros [[_ [D M]] [_ [_ N]]]; exact (N (conj D M))|].
  split; [intros [[_ [_ M]] [_ [_ [M' _]]]]; clear - M M'; lia|].
  intros [[_ [B _]] [_ [_ [_ B']]]]; clear - B B'; lia.
Qed.

(* the small class: n = 0 (empty-payload W driver), 1..1023 (short runner), n = 1024 (runJ sound from 1024);
   ij1: the short runner may cover 1..1024 as one composition cell *)
Lemma z12_small_split : forall n, C_small n -> exactly_one3 (n = 0) (1 <= n <= 1023) (n = 1024).
Proof. intros n S. unfold C_small in S. unfold exactly_one3. clear - S. lia. Qed.
Lemma z12_small_split2 : forall n, C_small n -> exactly_one2 (n = 0) (1 <= n <= 1024).
Proof. intros n S. unfold C_small in S. unfold exactly_one2. clear - S. lia. Qed.

Lemma z12_large_split : forall n : Z, 1024 < n -> n < 2 ^ 28 -> exactly_one2 (R_main n) (R_tail n).
Proof. intros n L R. unfold exactly_one2, R_main, R_tail. change (n < 268435456) in R. clear - L R. lia. Qed.

Theorem z12_coverage : forall n w h b, 0 <= n < 2 ^ 28 ->
  exactly_one5 (C_small n) (C_zeroed n w h b) (C_openfail_dims n w h b) (C_openfail_bpcs n w h b)
    (C_open n w h b) /\
  (C_small n -> exactly_one3 (n = 0) (1 <= n <= 1023) (n = 1024)) /\
  (C_zeroed n w h b -> 1025 <= n <= 268435455) /\
  (C_openfail_dims n w h b -> exactly_one2 (R_main n) (R_tail n)) /\
  (C_openfail_bpcs n w h b -> exactly_one2 (R_main n) (R_tail n)) /\
  (C_open n w h b -> exactly_one2 (R_main n) (R_tail n)).
Proof.
intros n w h b R. assert (R' : n < 2 ^ 28) by (clear - R; lia).
split; [exact (z12_partition n w h b R)|].
split; [exact (z12_small_split n)|].
split; [intros [L _]; change (n < 268435456) in R'; clear - R' L; lia|].
split; [intros [L _]; exact (z12_large_split n L R')|].
split; [intros [L _]; exact (z12_large_split n L R')|].
intros [L _]; exact (z12_large_split n L R').
Qed.
End Z12Coverage.

Print Assumptions z12_coverage.
