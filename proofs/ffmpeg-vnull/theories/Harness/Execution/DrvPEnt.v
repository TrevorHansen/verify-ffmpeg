(* DrvWE2: computation only.  DrvWE on DrvWG's driver (DrvWG.uexpWV) with each failure tagged by its path (one choice per node, reversed) and
   the node's input state, so a failing subtree can be re-checked alone (walkP replays a path). *)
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
Import ListNotations.
From Exp Require Import DrvWE2 LeafDefs.
From Exp Require PLDefs.
Import ListNotations.
Open Scope Z_scope.
(* DrvPEnt: computation only.  VNULL's harness entries on ANULL's l_entry pattern (LeafDefs), with the payload as the
   ghost block (10, atom 11) of symbolic size and no region on atom 10:
   - p_entry c lvl: sp = atom 0 with a LIB_STACK frame, ra = RA_LIB, tp literal, other registers atoms, FP registers
     atoms 100..131; the image split of l_imem (only hw4 and errno writable), with relro given by p_relro;
     cpu flags atoms 40 / 41; c and av_log_level parameters.
   - facts: atom 0 the stack; atom 10 = in (blk_fact); atom 11 = n in [1, NMAXP] (the payload block's size).
   - p_first = p_entry 0 (atom 43), p_later = p_entry &ff_vnull_decoder 0; PGS0 = [] (the payload is not a ghost block).
   - p_entry0 c lvl: n = 0 (atom 11 in [0, 0]), no ghost block. *)
Definition P_IMG_RELRO : list (Z * Z) := [(0x1ce000, 0x1f1000)].
Definition p_imem (rel : list (Z * Z)) (c lvl : sv) : smem :=
  map (fun r => if (r_lo r =? 0x1ce000) && (r_hi r =? 0x1f1000) then l_ro 0x1ce000 0x1f1000 (map (fun q => l_img (fst q) (snd q)) rel) else r) (l_imem c lvl).
Definition p_facts (lo hi : Z) : facts :=
  mkFacts [(0%nat, mkAF (CEIL_MIN + LIB_STACK) (2 ^ 47) 4); (11%nat, mkAF lo hi 0); (10%nat, mkAF 4096 (2 ^ 47) 0)] [] [].
Definition p_entryG (rel : list (Z * Z)) (lo hi : Z) (c lvl : sv) : sstate :=
  mkSST L_ENTRY l_regs0 (map (fun r => SOff (100 + r) 0) (seq 0 32)) (l_stack :: p_imem rel c lvl) None (p_facts lo hi).
Definition p_first : sstate := p_entryG P_IMG_RELRO 1 1024 (SLit 0) (SOff 43 0).
Definition p_later : sstate := p_entryG P_IMG_RELRO 1 1024 (SLit L_C) (SLit 0).
Definition PGS0 : list (nat * sv) := [].
Definition p_first0 : sstate := p_entryG P_IMG_RELRO 0 0 (SLit 0) (SOff 43 0).
Definition p_later0 : sstate := p_entryG P_IMG_RELRO 0 0 (SLit L_C) (SLit 0).
