(* av_frame_unref's final frame (Fu.frame_dflt, machine-memory form) gives FfgbSpec.frame_dflt (get_frame_defaults'
   bytes as fdef_chunks, the form of GetBuffer/FgbUnref and ff_get_buffer's failure exits), so the release contracts
   compose with the no-buffer case.  Pure lemma: no allocator, no run. *)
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
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fp.
From NativeWorld.Exp Require Import FuRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FuKit.
Require NativeWorld.Lib.Reusable.YN0d.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fu.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec.
Import ListNotations.
Open Scope Z_scope.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).

(* the non-zero default fields of Fu.frame_dflt other than extended_data (+96): (offset, width, value, bytes stated) *)
Definition FL : list (Z * nat * Z * nat) :=
  [(116, 8%nat, 18446744073709551615, 4%nat); (128, 4%nat, 1, 4%nat); (136, 8%nat, NOPTSv, 8%nat); (144, 8%nat, NOPTSv, 8%nat);
   (152, 8%nat, 4294967296, 8%nat); (280, 8%nat, 8589934592, 8%nat); (288, 8%nat, 8589934594, 8%nat); (304, 8%nat, NOPTSv, 8%nat)].
Definition fcov (e : Z * nat * Z * nat) (j : Z) : bool := let '(o, _, _, c) := e in (o <=? j) && (j <? o + Z.of_nat c).
Definition fval (j : Z) : Z :=
  match find (fun e => fcov e j) FL with Some (o, w, v, _) => le_byte v w (Z.to_nat (j - o)) | None => 0 end.

Lemma fu_bytes : forall m f, Fu.frame_dflt m f -> forall j, 0 <= j < 424 -> ~ (96 <= j < 104) ->
  mbyte zsegs m (f + j) = Some (Z_to_bv 8 (fval j)).
Proof.
intros m f (D1 & D2 & D3 & D4 & D5 & D6 & D7 & D8 & D9 & D10 & D11) j Hj N96.
unfold fval. destruct (find (fun e => fcov e j) FL) as [[[[o w] v] c]|] eqn:Hf.
- destruct (find_some _ _ Hf) as [Hin Hc]. unfold fcov in Hc. apply andb_prop in Hc as [C1 C2].
  apply Z.leb_le in C1. apply Z.ltb_lt in C2.
  set (k := Z.to_nat (j - o)). assert (Ek : Z.of_nat k = j - o) by (apply Z2Nat.id; lia).
  replace (f + j) with (f + o + Z.of_nat k) by lia.
  unfold FL in Hin. cbn [In] in Hin.
  repeat (destruct Hin as [E|Hin]; [injection E as <- <- <- <-;
    first [ exact (D3 k ltac:(lia)) | exact (D4 k ltac:(lia)) | exact (D5 k ltac:(lia)) | exact (D6 k ltac:(lia))
          | exact (D7 k ltac:(lia)) | exact (D8 k ltac:(lia)) | exact (D9 k ltac:(lia)) | exact (D10 k ltac:(lia)) ] |]).
  destruct Hin.
- assert (Hn : forall o w v c, In (o, w, v, c) FL -> ~ (o <= j < o + Z.of_nat c)).
  { intros o w v c Hin Hr. pose proof (find_none _ _ Hf _ Hin) as NC. unfold fcov in NC.
    apply andb_false_iff in NC as [NC|NC]; [apply Z.leb_gt in NC | apply Z.ltb_ge in NC]; lia. }
  pose proof (Hn 116 8%nat 18446744073709551615 4%nat ltac:(unfold FL; cbn [In]; auto 20)) as N1.
  pose proof (Hn 128 4%nat 1 4%nat ltac:(unfold FL; cbn [In]; auto 20)) as N2.
  pose proof (Hn 136 8%nat NOPTSv 8%nat ltac:(unfold FL; cbn [In]; auto 20)) as N3.
  pose proof (Hn 144 8%nat NOPTSv 8%nat ltac:(unfold FL; cbn [In]; auto 20)) as N4.
  pose proof (Hn 152 8%nat 4294967296 8%nat ltac:(unfold FL; cbn [In]; auto 20)) as N5.
  pose proof (Hn 280 8%nat 8589934592 8%nat ltac:(unfold FL; cbn [In]; auto 20)) as N6.
  pose proof (Hn 288 8%nat 8589934594 8%nat ltac:(unfold FL; cbn [In]; auto 20)) as N7.
  pose proof (Hn 304 8%nat NOPTSv 8%nat ltac:(unfold FL; cbn [In]; auto 20)) as N8.
  apply D11; lia.
Qed.

(* literal chunks (as in GetBuffer/FgbEinval, FgbEinv3, FgbUnref; restated here to keep this module independent of them) *)
Definition lit_chunk_d (ch : chunk) : bool :=
  match c_val ch with CZero _ => true | CVal _ (SLit _) => true | _ => false end.
Definition lit_val_d (ch : chunk) (j : Z) : Z :=
  match c_val ch with CZero _ => 0 | CVal _ (SLit z) => bv_unsigned (byte_of_word (Z_to_bv 64 z) j) | _ => 0 end.
Lemma lit_cbyte_d : forall E base ch i, lit_chunk_d ch = true ->
  cbyte zsegs E base (c_val ch) i = Some (Z_to_bv 8 (lit_val_d ch i)).
Proof.
intros E base [off cv] i Hl. unfold lit_chunk_d in Hl. unfold lit_val_d. cbn [c_val] in *.
destruct cv as [n v| n | n | d s n]; try discriminate Hl.
- destruct v; try discriminate Hl. cbn [cbyte sv_denot]. rewrite Z_to_bv_bv_unsigned. reflexivity.
- cbn [cbyte]. reflexivity.
Qed.

Definition dchk : bool :=
  forallb (fun ch => lit_chunk_d ch && forallb (fun k => let j := c_off ch + Z.of_nat k in
      negb ((96 <=? j) && (j <? 104)) && (0 <=? j) && (j <? 424) && Z.eqb (lit_val_d ch (Z.of_nat k)) (fval j))
    (seq 0 (Z.to_nat (c_len ch)))) NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec.fdef_chunks.
Lemma dchk_true : dchk = true. Proof. vm_compute. reflexivity. Qed.

(* av_frame_unref's reset frame is get_frame_defaults' frame in FfgbSpec's form *)
Theorem dflt_spec : forall h f, 0 <= f -> Fu.frame_dflt (h_mem h) f -> NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec.frame_dflt h f.
Proof.
intros h f Hf D. split.
- intros E. apply Forall_forall. intros ch Hin i Hi.
  pose proof dchk_true as C. unfold dchk in C. rewrite forallb_forall in C. specialize (C ch Hin). apply andb_prop in C as [Hl C].
  rewrite forallb_forall in C. specialize (C (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in C by lia.
  apply andb_prop in C as [C Heq]. apply andb_prop in C as [C Hlt]. apply andb_prop in C as [Hn H0].
  apply Z.eqb_eq in Heq. apply Z.ltb_lt in Hlt. apply Z.leb_le in H0. apply negb_true_iff, andb_false_iff in Hn.
  exists (Z_to_bv 8 (lit_val_d ch i)). split; [exact (lit_cbyte_d E (f + c_off ch) ch i Hl)|].
  rewrite <- Z.add_assoc, Heq. apply (fu_bytes _ f D); [lia|].
  destruct Hn as [Hn|Hn]; [apply Z.leb_gt in Hn | apply Z.ltb_ge in Hn]; lia.
- unfold h8, fld8. exact (proj1 (proj2 D)).
Qed.
End NativeWorldImage.
