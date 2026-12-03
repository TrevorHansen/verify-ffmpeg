(* Prepared actual-world data bridge. Compile only after the three native
   datatype modules exist. Matching nominal conversion is fully checked in
   CertificateDataPrototype.CertificateData; this actual instantiation remains
   source-only until that gate passes. No generator/execution equality used. *)
From Stdlib Require Import ZArith NArith List Bool.
From Exp Require DrvSDefs DrvUDefs DrvJG2.
From NativeWorld.Exp Require DrvSDefs DrvUDefs DrvJG2.
Module LegacyScan := Exp.DrvSDefs.
Module LegacyCert := Exp.DrvUDefs.
Module LegacyGeneration := Exp.DrvJG2.
Module NativeScan := NativeWorld.Exp.DrvSDefs.
Module NativeCert := NativeWorld.Exp.DrvUDefs.
Module NativeGeneration := NativeWorld.Exp.DrvJG2.
Import ListNotations.
Definition import_scan (s : LegacyScan.scspec) : NativeScan.scspec :=
NativeScan.SCS (LegacyScan.sc_a s) (LegacyScan.sc_inv s) (LegacyScan.sc_meas s)
 (LegacyScan.sc_np s) (LegacyScan.sc_depth s) (LegacyScan.sc_fuel s) (LegacyScan.sc_stops s).
Definition export_scan (s : NativeScan.scspec) : LegacyScan.scspec :=
LegacyScan.SCS (NativeScan.sc_a s) (NativeScan.sc_inv s) (NativeScan.sc_meas s)
 (NativeScan.sc_np s) (NativeScan.sc_depth s) (NativeScan.sc_fuel s) (NativeScan.sc_stops s).
Lemma export_import_scan s : export_scan (import_scan s) = s.
Proof. destruct s; reflexivity. Qed.
Lemma import_export_scan s : import_scan (export_scan s) = s.
Proof. destruct s; reflexivity. Qed.
Fixpoint import_cert (c : LegacyCert.certU) : NativeCert.certU :=
match c with
| LegacyCert.CULeaf => NativeCert.CULeaf
| LegacyCert.CUBranch t f => NativeCert.CUBranch (import_cert t) (import_cert f)
| LegacyCert.CUPm s => NativeCert.CUPm (import_cert s)
| LegacyCert.CUFree s => NativeCert.CUFree (import_cert s)
| LegacyCert.CUFreeNull s => NativeCert.CUFreeNull (import_cert s)
| LegacyCert.CUReallocNull s => NativeCert.CUReallocNull (import_cert s)
| LegacyCert.CUMemset s => NativeCert.CUMemset (import_cert s)
| LegacyCert.CUMemcpy s => NativeCert.CUMemcpy (import_cert s)
| LegacyCert.CUSplit0 z nz => NativeCert.CUSplit0 (import_cert z) (import_cert nz)
| LegacyCert.CUMemcpy0 s => NativeCert.CUMemcpy0 (import_cert s)
| LegacyCert.CUJoin J k gs sub rest => NativeCert.CUJoin J k gs (import_cert sub) (import_cert rest)
| LegacyCert.CULoop m mb body => NativeCert.CULoop m mb (import_cert body)
| LegacyCert.CUGoto i r => NativeCert.CUGoto i r
| LegacyCert.CUScan sc cs => NativeCert.CUScan (import_scan sc) (map import_cert cs)
end.
Fixpoint export_cert (c : NativeCert.certU) : LegacyCert.certU :=
match c with
| NativeCert.CULeaf => LegacyCert.CULeaf
| NativeCert.CUBranch t f => LegacyCert.CUBranch (export_cert t) (export_cert f)
| NativeCert.CUPm s => LegacyCert.CUPm (export_cert s)
| NativeCert.CUFree s => LegacyCert.CUFree (export_cert s)
| NativeCert.CUFreeNull s => LegacyCert.CUFreeNull (export_cert s)
| NativeCert.CUReallocNull s => LegacyCert.CUReallocNull (export_cert s)
| NativeCert.CUMemset s => LegacyCert.CUMemset (export_cert s)
| NativeCert.CUMemcpy s => LegacyCert.CUMemcpy (export_cert s)
| NativeCert.CUSplit0 z nz => LegacyCert.CUSplit0 (export_cert z) (export_cert nz)
| NativeCert.CUMemcpy0 s => LegacyCert.CUMemcpy0 (export_cert s)
| NativeCert.CUJoin J k gs sub rest => LegacyCert.CUJoin J k gs (export_cert sub) (export_cert rest)
| NativeCert.CULoop m mb body => LegacyCert.CULoop m mb (export_cert body)
| NativeCert.CUGoto i r => LegacyCert.CUGoto i r
| NativeCert.CUScan sc cs => LegacyCert.CUScan (export_scan sc) (map export_cert cs)
end.
Lemma export_import_cert : forall c, export_cert (import_cert c) = c.
Proof.
apply (LegacyCert.certU_ind' (fun c => export_cert (import_cert c) = c));
  intros; cbn [import_cert export_cert]; try (f_equal; assumption); try reflexivity.
rewrite export_import_scan. f_equal.
induction H as [|h t Hh Ht IH]; cbn; [reflexivity|]. rewrite Hh, IH. reflexivity.
Qed.
Definition import_generation (g : LegacyGeneration.grT) : NativeGeneration.grT :=
NativeGeneration.GRT (import_cert (LegacyGeneration.t_c g)) (LegacyGeneration.t_arr g) (LegacyGeneration.t_st g).
Definition export_generation (g : NativeGeneration.grT) : LegacyGeneration.grT :=
LegacyGeneration.GRT (export_cert (NativeGeneration.t_c g)) (NativeGeneration.t_arr g) (NativeGeneration.t_st g).
Lemma export_import_generation g : export_generation (import_generation g) = g.
Proof. destruct g as [c a st]. change (LegacyGeneration.GRT (export_cert (import_cert c)) a st = LegacyGeneration.GRT c a st). rewrite export_import_cert. reflexivity. Qed.
Definition certificate_data_checked :=
(@export_import_scan, @import_export_scan, @export_import_cert, @export_import_generation).
Goal True. idtac "AUDIT::certificate_data_checked". Abort.
Print Assumptions certificate_data_checked.
