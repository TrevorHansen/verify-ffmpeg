From Exp Require Import SmallMapBudget.
(* DrvKNum: the numeric side conditions of DrvKSound / DrvKSoundW (driveB's RK, DrvBRes) at the net contract's allocator
   parameters (ANULL's RIa = RK 8000 (2 ^ 28 + 8192) 2 _ 0, BdA = bnd 2 8000 (2 ^ 28 + 8192) 6): hmax = 8000, Lm = (2 ^ 28 + 8192), sb = 6, Ub = 2, with
   Mg = 17 (certB_live of VNULL's certificates, DrvKG) and N = RES_N = 2^12 (VLU1.NU, the checked verdicts' N). *)
From Stdlib Require Import ZArith List Bool Lia.
From LinuxProcessSemantics.LinuxProcessSem Require Import
BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YK15 YM06 YM02 YM05.
From ProofKit.Reusable Require Import
YO0i YO0f YO0g YO0q YO0x YO0e.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import
YO0d YO05 YO02 YO03 YO0p YO0j YO0m YO0l YO0n YO0k YO0o.
From Exp Require Import ResA ResB Bal7a.
Local Open Scope Z_scope.

Lemma vnull_side_okK :
  2 ^ 20 <= (2 ^ 28 + 8192) /\ page_round (RES_N + IB + UNIT) <= (2 ^ 28 + 8192) /\ 0 <= 6 /\ 8000 < 101 * (2 ^ (6 + 1) - 2 - 6) /\
  Z.of_nat (64 * (S (2 + 17) + 48) + 130) <= 8000 /\ room (SmallMapBudget.bnd_small (2 + 17) 8000 ((2 ^ 28 + 8192)) 6) RES_N.
Proof.
unfold room, SmallMapBudget.bnd_small, SmallMapBudget.SMALL_LIMIT, bnd, brkb, shcap, page_round, RES_N, MG_LIVE, MG_SLOTS, MG_REQ, MMAX, PGSZ, IB, UNIT, METAS_PER_AREA;
cbn; lia.
Qed.
Print Assumptions vnull_side_okK.
