From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import
  BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import
  YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import
  YH00 YH02 YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04 YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZImage.
From Exp Require Import StepX CallF CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB AlgnB FoldBytes DrvDefs
  ResB Drv2Defs DrvRDefs Mset1 Drv5Defs.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a YL0o YL02.
From Exp Require Import LoopCov LoopX JoinCov DrvLDefs.
From Exp Require JoinDefs JoinAU.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr DrvSDefs.
From Exp Require Import EngY LinFM LinCov LinExit LinStep Drv6Defs Drv6S2 Drv6SDefs BigV.
From Exp Require Import DrvUDefs.
From Exp Require Import VLDefs DrvWDefs DrvWG.
From Exp Require VLU.
From Exp Require Import VL1 VLInv DrvVInv.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
(* DrvWInv: computation only.  DrvVInv's INV1 with (1) the end pointer as the atom AE in memory too (the frame slot
   48(sp) holds end; a path that reloads it got in + size, not AE, and the covers of s9 failed) and (2) the zero
   chunks of the 104-byte blocks (the AVPackets) split into 4-byte pieces, so a path that rewrites some of their
   fields in other widths still covers them (each piece lies in one zero chunk of the state). *)
Definition rep_cv (c : cval) : cval := match c with CVal w v => CVal w (rep_end v) | _ => c end.
Fixpoint zpieces (o : Z) (n : nat) : list chunk :=
  match n with O => [] | S n' => mkChunk o (CZero 4) :: zpieces (o + 4) n' end.
Definition split_ch (c : chunk) : list chunk :=
  match c_val c with
  | CZero l => if (l mod 4 =? 0) && (c_off c mod 4 =? 0) then zpieces (c_off c) (Z.to_nat (l / 4)) else [c]
  | _ => [c]
  end.
Definition inv2_region (r : YP09.region) : YP09.region :=
  let cs := map (fun c => mkChunk (c_off c) (rep_cv (c_val c))) (r_chunks r) in
  let cs' := match r_base r with
             | Some n => if (r_lo r =? 0) && (r_hi r =? 104) && negb (Nat.eqb n 0) then flat_map split_ch cs else cs
             | None => cs end in
  YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) cs'.
Definition INV2 : sstate := Eval vm_compute in
  mkSST (ss_pc INV1) (ss_regs INV1) (ss_fregs INV1) (map inv2_region (ss_mem INV1)) (ss_resv INV1) (ss_facts INV1).
Definition fixedI2 : list nat := map fst GSI ++ [0%nat; 10%nat; 11%nat].
(* the three arrivals from the entry *)
Time Eval vm_compute in map (fun L => let L' := reord INV2 L in let '(s, bad) := ren_by_au fixedI2 INV2 L' in
   (bad, ss_covers3W (map fst GSI) s INV2 L')) ARR.
Eval vm_compute in map (fun r => (r_base r, length (r_chunks r))) (ss_mem INV2).
