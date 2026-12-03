(* Rea port, top: musl's realloc in ANULL's binary (0x1b9680), run symbolically by the ported proofs of
   omx-clap-core/fuzz_state (Reusable/Q, renamed with a Rea prefix), against the allocator model's realloc.
   - rea_realloc_null : realloc(NULL, n), any 0 <= n < 2^62 (it is malloc).
   - rea_realloc_lt   : realloc(p, n) for any live block p and 0 <= n < MMAP_THRESHOLD: no mremap on any path.
   - rea_realloc_full : any 0 <= n < 2^62, under MREF_T (ReaW0c.v): this kit's knode asks KMremap for a refusal
     branch, which ACFG's spurious-refusal filter removes whenever mremap could succeed. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import
BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YK0s YK15 YM06.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YH00 YH03 YH02.
From ProofKit.Reusable Require Import YO0i YO0f YO0x.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03 YN2b.
From ProofKit.Reusable Require Import YM05.
From Exp Require Import ReaDefs ReaW0c ReaT00 ReaT01 ReaT02 ReaV02 ReaX08 ReaY03.
Import ListNotations.
Open Scope Z_scope.
Section a. Context {fx : PropExec.FPState} {rc : YM05.RunCeil}.
Section u.
Variable B : malloc_syms.
Variable MR : MR_t.
Let segs := ms_segs B.
Definition realloc_realizes_lt : Prop :=
forall pc L A regs mem md p nold n,
rea_ms_realloc = Some pc ->
call_pre_k B MR REALLOC_STACK L A regs mem md ->
In (p, nold) (user_blocks A) ->
getr regs 10 = Z_to_bv 64 (ptr_addr L p) -> getr regs 11 = Z_to_bv 64 n ->
0 <= n < MMAP_THRESHOLD ->
mreal segs (mkCfg (mkst regs (Z_to_bv 64 pc) mem (seg_rom segs)) md)
(realloc (Some p) n A)
(realloc_leaf B MR L A regs mem md p nold n).
End u.
Theorem rea_realloc_null : realloc_null_realizes src0_msyms (MRx src0_msyms).
Proof using. exact src0_realloc_null_realizes. Qed.
Theorem rea_realloc_lt : realloc_realizes_lt src0_msyms (MRx src0_msyms).
Proof using.
intros pc L A regs mem md p nold n Hpc PRE Hin H10 H11 Hn.
assert (Hn62 : 0 <= n < 2 ^ 62) by (unfold MMAP_THRESHOLD in Hn; lia).
assert (HW : WF A) by (destruct PRE as (_ & HW & _); exact HW).
destruct (user_blocks_frame A p nold HW Hin) as (g & am & idx & fr & Hu & Hidx & Hfr & Hk & Hn' & Hp).
destruct (@inv_groups [] None U0 A HW g am Hu) as (_ & _ & _ & Hc & _).
destruct Hc as [(H63 & _) | ((_ & Hlt) & _)].
- exact (realloc_k3b_lt pc L A regs mem md p nold n g am idx fr Hpc PRE Hin H10 H11 Hn Hu Hidx Hfr Hk Hn' Hp H63).
- exact (realloc_small realloc_fb_gen pc L A regs mem md p nold n g am idx fr Hpc PRE Hin H10 H11 Hn62 Hu Hidx Hfr Hk Hn' Hp Hlt).
Qed.
Theorem rea_realloc_full : MREF_T -> realloc_realizes src0_msyms (MRx src0_msyms).
Proof using. exact src0_realloc_realizes. Qed.
End a.
Print Assumptions rea_realloc_null.
Print Assumptions rea_realloc_lt.
Print Assumptions rea_realloc_full.
