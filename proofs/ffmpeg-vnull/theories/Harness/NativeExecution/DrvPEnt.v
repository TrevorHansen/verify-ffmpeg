From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWE2.
Require NativeWorld.Exp.DrvWG.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PLDefs.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLU.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* DrvWE2: computation only.  DrvWE on DrvWG's driver (DrvWG.uexpWV) with each failure tagged by its path (one choice per node, reversed) and
   the node's input state, so a failing subtree can be re-checked alone (walkP replays a path). *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld.Lib.Reusable Require Import YL0g.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs DrvRDefs Mset1 Drv5Defs.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require Import DrvLDefs.
From NativeWorld.Exp Require JoinDefs.
From Exp Require JoinAU.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvSDefs.
From Exp Require Import EngY LinFM LinCov LinExit LinStep.
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs BigV.
From NativeWorld.Exp Require Import DrvUDefs.
From NativeWorld.Exp Require Import VLDefs DrvWDefs DrvWG.
From NativeWorld.Exp Require VLU.
Import ListNotations.
From NativeWorld.Exp Require Import DrvWE2 LeafDefs.
From NativeWorld.Exp Require PLDefs.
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

End NativeWorldImage.
