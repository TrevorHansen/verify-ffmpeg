# ZERO12V (`zero12v`, `ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer`) on FFmpeg `9a9f834f0d3c` and LPS `c0dd863a`

Current-status record, layout and commands for this root. Maintained root created 2026-11-30 under the owner's
authorisation ("Yes, please create 012vs maintained root", B155) from the scratch world `runs/zero12v-world-root/`
(job `runs/z12-root/`, report `runs/z12-root/ROOT-REPORT.md`).

## Source code

Paths from the root of the FFmpeg repository at `9a9f834f0d3c`:

- Decoder: `libavcodec/012v.c` (`ff_zero12v_decoder`; `zero12v_decode_init`, `zero12v_decode_frame`)
- Fuzzer harness: `tools/target_dec_fuzzer.c`

## Status

**Complete at the native standard (2026-12-01, independent root review la76), with 43 kernel-verdict premises
pending. Not proved.** In the words of AGENTS.md: accepted natively, verdicts pending. The label was first given on
2026-11-30 too early and withdrawn the same morning (daily review E1); the three gates then open are now closed: the
independent root review (`../../runs/z12-root-review-la76/REPORT.md`, "met after these fixes", both fixes applied),
the accounting of every internal cut and loop invariant (`../../runs/z12-native-gates/CUT-ACCOUNTING.tsv`, 159 rows,
read with `CUT-ACCOUNTING.NOTE.md`), and the stage-7 witnesses built under Dune (`../../runs/z12-native-gates/`).

- The audited top theorem `NativeWorld.ZERO12V.Final.ZERO12VFinal.zero12v_top` (gate `ZERO12V_TOP`,
  `audits/Top.v`) concludes `Statements.plain_halts` and, for every image, exact per-call preservation of the
  multiset of live blocks (`zero12v_contract_exact_on image RIa BdA`). It is CONDITIONAL on exactly the 43 named
  premises listed under "Exact premises": each is one certificate's closed verdict statement `V_* Z12DataAll`. Every
  one of the 43 certificates has been accepted by the native checker (executable evidence, not proof); none has a
  kernel verdict in this root. The kernel check is one campaign for all decoders at the end (owner, 2026-11-29).
- 2026-12-02 (B227, `../../runs/z12-share-trim/`): 30 of the 43 certificates were regenerated with exit sharing and head
  trimming: the six held-loop NESTs (HL0-2, HT0-2) and the twelve zeroed bodies (ZB00-ZB32) were walked again with the
  packet-loop exit shared and their heads trimmed to the conditions their checks use; the twelve entries that end at
  those heads (POS/TAIL first and later, ZF0-3, ZL0-3) were walked again pinned to the trimmed heads. Each is accepted
  natively. The zeroed heads ZP/ZG are now the trimmed bodies' own heads (no longer `forgetA` of the zeroed entry's
  emitted heads). The other 13 certificates are unchanged. The 43 premise names and statements are unchanged; only
  the data they are applied to changed (`Z12DataAll` reads the regenerated `Z12Data` modules). The same procedure on
  the catalogue image (PR branch) has all 43 verdicts kernel-checked. The regenerated data, exports and binding data
  have not been independently reviewed.
- The same theorem at the concrete record is gated as `ZERO12V_TOP_CONCRETE` (`Z12TopConcrete.zero12v_top_concrete`,
  hypotheses exactly the same 43 `V_* Z12DataAll`). `Z12DataAll` (81 fields) is tied to the inputs the 43 accepted
  certificates were checked against (certificate, start P/K/G, target and stop lists, 19 selected heads) by the
  generated binding gate `theories/Composition/Verdicts/Z12Bindings.v`: 315 conversion equalities, all `eq_refl`,
  compiled in the top audit's closure. The gate is data identity only; it is not a checker verdict.
- Closed pieces in the same top gate, no premise: `ZERO12V_DECODE_CLOSED` (`ZGbClosed.zero12v_body_closed`, the
  decode function's contract `S_packet` at `CA_decode_frame`) and `ZERO12V_RULES_CLOSED` (`Z12Inst.z12_table_closed`,
  the rule table `RULES_Z12X`).
- Allowed assumptions of every top term: `Classical_Prop.classic`, `functional_extensionality_dep` and 14 Rocq
  primitives (`audits/policy.json`, 16 names).
- Scope: this binary and model, command-line inputs below 256 MiB, the harness's own frame-size and iteration caps;
  see the scope card below.

Gates of the native standard (GOAL.md) and where each is recorded:

| Gate | Result | Record |
| --- | --- | --- |
| 43 certificates accepted natively | all 43 | 13 unchanged: `../../runs/zero12v-pipe4/VERDICTS.tsv`, `../../runs/zero12v-split/queue-split/QUEUE.tsv`; 30 regenerated 2026-12-02: `../../runs/z12-share-trim/PROGRESS.md` (walk logs `out/r*-on.log`, trim logs `logs/r*-trim.out`, entry runs `entries/rwork-*`) |
| Composition and split review | sound, conditional on the 43 verdicts | `../../runs/zero12v-compose-review-ir6/REPORT.md`, `../../runs/zero12v-split-review-ke1/REPORT.md` |
| Concrete record and binding gate review | sound, conditional on the 43 verdicts | `../../runs/z12-concrete-review-la24/REPORT.md` |
| Stage 6 runtime receipt (current statement text) | accepted with listed gaps (la49) | `../../evidence/rule16-20261130-zero12v/README.md` |
| Stage 7 first-call witness | `zero12v_first_call_witness` Qed (scratch); review la55: sound | `../../runs/z12-witness2/WITNESS.md`, `../../runs/z12-witness-review-la55/REPORT.md` |
| Stage 7 later-call and harness-entry witnesses | `zero12v_later_call_witness`, `zero12v_entry_witness` Qed (scratch); review la57: sound | `../../runs/z12-witness3/WITNESS.md`, `../../runs/z12-witness3/entry/ENTRY-WITNESS.md`, `../../runs/z12-witness-review2-la57/REPORT.md` |
| Stage 7 witnesses under Dune (rule 9) | the three witnesses and `entry_fires`, `dpre_fires`, `fs0_instance` build under Dune in a private copy of this root (only Require lines changed; assumptions as reviewed); la76: the reviewed theorems, unchanged | `../../runs/z12-native-gates/HANDBACK.md`, `witness-sources.json`, `witness-endpoints.json`, `witness-require.diff`, `logs/z12ng-build1.log`; build `../../runs/dune-build/ffmpeg-zero12v-main/z12ng/` |
| Stage 7 internal cuts and loop invariants | 159 rows: 100 derived (kernel-checked), 37 derived through a named pending verdict, 14 satisfiability lemma (incl. `ZRowSat.zero12v_row_invariant_sat`, closed), 8 OPEN RISK OF VACUITY that la76 found not blocking (four off the closed path; four refusal legs of `GBpre_jP` and their callee preconditions, whose success leg is witnessed). "Entered" means a conditional predecessor derivation, not native reachability | `../../runs/z12-native-gates/CUT-ACCOUNTING.tsv`, `CUT-ACCOUNTING.NOTE.md`; review `../../runs/z12-root-review-la76/REPORT.md` |
| Independent review of this root | native standard met after two record fixes (applied 2026-12-01); fresh `top_premises --check-readme` passes; no theorem defect | `../../runs/z12-root-review-la76/REPORT.md` |
| Allocation order at the first decode call | recorded, equal to the witness's order (executable evidence) | `../../runs/z12-allocorder/ALLOCORDER.md` |
| Four exact audits of this root | all four pass (renewed 2026-12-02 after the premise doc-string regeneration, `check.py --verify`): core 890, readonly 740, runtime-core 932, top 1652 recursive objects (unchanged); fresh strict assumption queries pass, within the 16 allowed names | `../../runs/z12-baseline/receipts/` (`finish_root.py --collect-receipts` from the private build z12bl; unit log `../../runs/z12-baseline/logs/verify.log`, job `../../runs/z12-baseline/job-verify/`); earlier receipts `../../runs/z12-share-trim/receipts/` (2026-12-02, after the B227 data regeneration, before the doc strings), `../../runs/z12-root-lazy/receipts/` (2026-12-02, before the regeneration), `../../runs/z12-root/receipts/` (2026-11-30) |
| README premise block against the compiled top | agrees: 43 premises (2026-12-02 after the premise doc-string regeneration, build identity `../../runs/z12-baseline/identity.json` from the top receipt; premise report equal to the one before (sha256 7de6cb58…) in theorem, type, the 43 names and statements and the 16 assumptions; only the 30 regenerated doc strings differ, new sha256 4c4aa850…) | `top_premises.py --check-readme` (commands below) |

Scope card (generated by `tools/proofkit-integration/scope-card/scope_card.py` with `specs/zero12v.json`, 0 UNKNOWN
fields; it cites the scratch world's paths, and its "proof_status" field quotes old scratch text):
`../../runs/z12-root/scope/SCOPE.md`.

## Pins

| What | Pin |
| --- | --- |
| FFmpeg | `9a9f834f0d3c65980d608897ffbaf04d44a0e106` |
| LPS | `c0dd863a0f8f307beca7f2ee5cb4d7686a875779` |
| Binary (plain ELF sha256) | `89fed2aec52031cc716fb5ad3fb6e878a02f2dae856a21f7c594b63b173a7383` |
| Binary path | `../../runs/zero12v-body/world/bin/ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.plain` (byte-identical to `../../runs/pilot-build/FFmpeg-new/.proof-build/9a9f834f0d3c-zero12v/artifacts/ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer/`) |
| Top theorem | `NativeWorld.ZERO12V.Final.ZERO12VFinal.zero12v_top` (gate `ZERO12V_TOP`, `audits/Top.v`) |
| Top gate terms | `ZERO12V_TOP`, `ZERO12V_DECODE_CLOSED`, `ZERO12V_RULES_CLOSED`, `ZERO12V_TOP_CONCRETE` |
| Allowed assumptions | 16 (`audits/policy.json`) |
| Binding data file | `../../runs/z12-share-trim/rbind/zero12v.json` with its selector recipe `../../runs/z12-share-trim/rbind/zero12v-recipe.json` (2026-12-02; before: `../../runs/v210x-binding-fix-kh1/data/zero12v.json`); sha256 recorded in `theories/Harness/Structure/Z12BindingData.pins.json` |

## Exact premises

Each premise is a pending kernel verdict. The block is source-derived from `theories/Composition/ZERO12VPremises.v`
and checked against the compiled top with `top_premises.py --check-readme`.

<!-- generated by tools/ffmpeg-main/top_premises.py from the compiled zero12v_top; do not edit -->
43 premises of `NativeWorld.ZERO12V.Final.ZERO12VFinal.zero12v_top`:

1. `zero12v_PV_POS_FIRST := V_POS_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VPosFirst.v_pos_first; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
2. `zero12v_PV_POS_LATER := V_POS_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VPosLater.v_pos_later; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
3. `zero12v_PV_HL0 := V_HL0 Z12DataAll`  
   PENDING kernel verdict: Z12VHL0.v_hl0_nest; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
4. `zero12v_PV_HL1 := V_HL1 Z12DataAll`  
   PENDING kernel verdict: Z12VHL1.v_hl1_nest; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
5. `zero12v_PV_HL2 := V_HL2 Z12DataAll`  
   PENDING kernel verdict: Z12VHL2.v_hl2_nest; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
6. `zero12v_PV_SM_FIRST := V_SM_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VSmFirst.v_sm_first; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
7. `zero12v_PV_SM_LATER := V_SM_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VSmLater.v_sm_later; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
8. `zero12v_PV_SM_BODY := V_SM_BODY Z12DataAll`  
   PENDING kernel verdict: Z12VSmBody.v_sm_body; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
9. `zero12v_PV_EM_FIRST := V_EM_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VEmFirst.v_em_first; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
10. `zero12v_PV_EM_LATER := V_EM_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VEmLater.v_em_later; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
11. `zero12v_PV_DIMS_FIRST := V_DIMS_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VDimsFirst.v_dims_first; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
12. `zero12v_PV_DIMS_LATER := V_DIMS_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VDimsLater.v_dims_later; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
13. `zero12v_PV_DIMST_FIRST := V_DIMST_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VDimstFirst.v_dimst_first; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
14. `zero12v_PV_DIMST_LATER := V_DIMST_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VDimstLater.v_dimst_later; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
15. `zero12v_PV_BPCS_FIRST := V_BPCS_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VBpcsFirst.v_bpcs_first; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
16. `zero12v_PV_BPCS_LATER := V_BPCS_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VBpcsLater.v_bpcs_later; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
17. `zero12v_PV_BPCST_FIRST := V_BPCST_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VBpcstFirst.v_bpcst_first; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
18. `zero12v_PV_BPCST_LATER := V_BPCST_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VBpcstLater.v_bpcst_later; native evidence and data identities: runs/zero12v-pipe4/VERDICTS.tsv, runs/zero12v-split/queue-split/QUEUE.tsv; review runs/zero12v-split-review-ke1/REPORT.md. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
19. `zero12v_PV_TAIL_FIRST := V_TAIL_FIRST Z12DataAll`  
   PENDING kernel verdict: Z12VTailFirst.v_tail_first; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
20. `zero12v_PV_TAIL_LATER := V_TAIL_LATER Z12DataAll`  
   PENDING kernel verdict: Z12VTailLater.v_tail_later; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
21. `zero12v_PV_HT0 := V_HT0 Z12DataAll`  
   PENDING kernel verdict: Z12VHT0.v_ht0_nest; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
22. `zero12v_PV_HT1 := V_HT1 Z12DataAll`  
   PENDING kernel verdict: Z12VHT1.v_ht1_nest; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
23. `zero12v_PV_HT2 := V_HT2 Z12DataAll`  
   PENDING kernel verdict: Z12VHT2.v_ht2_nest; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
24. `zero12v_PV_ZF0 := V_ZF0 Z12DataAll`  
   PENDING kernel verdict: Z12VZF0.v_zf0; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
25. `zero12v_PV_ZF1 := V_ZF1 Z12DataAll`  
   PENDING kernel verdict: Z12VZF1.v_zf1; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
26. `zero12v_PV_ZF2 := V_ZF2 Z12DataAll`  
   PENDING kernel verdict: Z12VZF2.v_zf2; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
27. `zero12v_PV_ZF3 := V_ZF3 Z12DataAll`  
   PENDING kernel verdict: Z12VZF3.v_zf3; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
28. `zero12v_PV_ZL0 := V_ZL0 Z12DataAll`  
   PENDING kernel verdict: Z12VZL0.v_zl0; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
29. `zero12v_PV_ZL1 := V_ZL1 Z12DataAll`  
   PENDING kernel verdict: Z12VZL1.v_zl1; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
30. `zero12v_PV_ZL2 := V_ZL2 Z12DataAll`  
   PENDING kernel verdict: Z12VZL2.v_zl2; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
31. `zero12v_PV_ZL3 := V_ZL3 Z12DataAll`  
   PENDING kernel verdict: Z12VZL3.v_zl3; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
32. `zero12v_PV_ZB00 := V_ZB00 Z12DataAll`  
   PENDING kernel verdict: Z12VZB00.v_zb00; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
33. `zero12v_PV_ZB01 := V_ZB01 Z12DataAll`  
   PENDING kernel verdict: Z12VZB01.v_zb01; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
34. `zero12v_PV_ZB02 := V_ZB02 Z12DataAll`  
   PENDING kernel verdict: Z12VZB02.v_zb02; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
35. `zero12v_PV_ZB10 := V_ZB10 Z12DataAll`  
   PENDING kernel verdict: Z12VZB10.v_zb10; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
36. `zero12v_PV_ZB11 := V_ZB11 Z12DataAll`  
   PENDING kernel verdict: Z12VZB11.v_zb11; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
37. `zero12v_PV_ZB12 := V_ZB12 Z12DataAll`  
   PENDING kernel verdict: Z12VZB12.v_zb12; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
38. `zero12v_PV_ZB20 := V_ZB20 Z12DataAll`  
   PENDING kernel verdict: Z12VZB20.v_zb20; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
39. `zero12v_PV_ZB21 := V_ZB21 Z12DataAll`  
   PENDING kernel verdict: Z12VZB21.v_zb21; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
40. `zero12v_PV_ZB22 := V_ZB22 Z12DataAll`  
   PENDING kernel verdict: Z12VZB22.v_zb22; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
41. `zero12v_PV_ZB30 := V_ZB30 Z12DataAll`  
   PENDING kernel verdict: Z12VZB30.v_zb30; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
42. `zero12v_PV_ZB31 := V_ZB31 Z12DataAll`  
   PENDING kernel verdict: Z12VZB31.v_zb31; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
43. `zero12v_PV_ZB32 := V_ZB32 Z12DataAll`  
   PENDING kernel verdict: Z12VZB32.v_zb32; native evidence and data identities: runs/z12-share-trim/PROGRESS.md and HANDBACK.md (B227: exit sharing and head trimming, entries re-walked against the trimmed heads; native acceptance logs out/, entries/); data review pending. Certificate and checker inputs bound to Z12DataAll by the generated gate Z12Bindings.
<!-- end generated -->

## Open

- The 43 kernel verdicts (final campaign, all decoders, owner 2026-11-29). Each verdict module named above is staged
  for the split layout in `../../runs/zero12v-split/` and not built; the certificate data is in
  `theories/Harness/Structure/Z12Data/` and `Z12Exports/`. No verdict module is in this root.
- Stage 7 scope (la57 finding 1): the three witnesses are local entry witnesses at a 32-byte short-packet rejection
  (w=24, ht=579). They exhibit no successful render-loop state and no held-frame state; internal body cuts are not
  each witnessed (they are accounted instead: `../../runs/z12-native-gates/CUT-ACCOUNTING.tsv`). The witnesses are
  built under Dune in a private copy of this root (`../../runs/z12-native-gates/`) and are not modules of this root;
  they rest on the m1 startup facts, for which there is no launch-existence theorem.
- Eight OPEN RISK OF VACUITY rows in the cut accounting (A09, `rs_inv`, `rf_inv`, `gh_gen` off the closed path; K03/K04
  EINVAL/ENOMEM legs of `GBpre_jP`, K18 `csn_pre`, K26 `fu_pre_n` without instances). la76: not blocking.
- `theories/Image/Project/Statements.v:3-4` names commit 5ab56a36 in its generated header; the image and pins are
  9a9f834f and the formal statement uses the correct `Images.plain` (la76; fix in the next authorised refresh).
- Stage 6 rule observations: the accepted receipt evaluated RULES_Z12X with `rulecheck.py` before its omitted-window
  fix (B221). Closed by new executable evidence: a snapshot-exporting re-acquisition of every rule acquisition under the
  fixed decision changed no verdict (75,080 records, 0 undecided); independent review la86 accepted it as a supplement
  (`../../evidence/rule16-20261130-zero12v/supplement-20261201-rules/`).
- Stage 6 receipt gaps listed by la49 (model realization, MR/room, abstract equalities) are covered by signed
  dispositions, not by observation (`../../evidence/rule16-20261130-zero12v/`).
- The binding data file `zero12v.json` still carries the label CANDIDATE/UNREVIEWED; the concrete record and the
  gate generated from it were reviewed sound by la24 and the regenerated gate has the same 315 equalities.
- B227 regeneration (2026-12-02): the binding data now uses an external selector recipe
  (`../../runs/z12-share-trim/rbind/zero12v-recipe.json`): the 30 regenerated certificates and the 30 head fields are
  `computed` selectors naming this root's `Z12Data` modules (the shape AURA2's recipe uses); K selectors and providers
  are unchanged. `Z12Bindings.v` is byte-identical; `Z12BindingData.v` changed. Independently reviewed: `../../runs/z12-st-review-la104/REPORT.md` ("commit as is"; 30 fresh native re-checks pass).
- The premise doc strings in `ZERO12VPremises.v` and the premise block were regenerated on 2026-12-02 (B227,
  `../../runs/z12-baseline/`) from `../../runs/z12-share-trim/rbind/root-finish-spec.json` after the root-finish
  baseline was adopted; only the 30 regenerated certificates' doc strings changed. Their text says "data review
  pending", written before review la104 (`../../runs/z12-st-review-la104/REPORT.md`, commit as is).

## Differences from the scratch world

- Paths: `project.json`, `dependency-policy.json` and `regeneration.json` name the same binary, twin and symbol
  files from this root's location. The digest of `regeneration.json` "inputs" names those paths, so the header
  line of 39 generated image-layer files changed (no other byte; `regenerate_image.py --check` passes).
- Binding gate: regenerated with the installed `composition.bind_heads` (commit 3b7a5fc0). The selected-head data
  is the Structure module `NativeWorld.VSkel.Z12BindingData` (with its `.pins.json` sidecar), and the gate
  `Z12Bindings.v` needs no lint exception: the two `layers.json` exceptions of the scratch world are removed.
- Gates, policy, `ZERO12VPremises.v` and `ZERO12VFinal.v` are generated by
  `tools/proofkit-integration/root-finish/finish_root.py` from `../../runs/z12-root/rootfinish/root-finish-spec.json`.
  The scratch gate term `ZERO12V_TOP_OF_VERDICTS` (the same top for every data record) is not gated here; the
  generated `ZERO12V_TOP` applies it at `Z12DataAll`.

## Layout and commands

The root has the standard native layout (`theories/` sources, `assembly/` Dune recipes, `audits/` typed gates and
`policy.json`, `layers.json` lint rules, `module-map.json`, `source-manifest.json`). ZERO12V-specific parts:

| Path | Contents |
| --- | --- |
| `theories/Codec/` | decode-function proof (`BodyHand/ZGbClosed.v`), rule table `Rule/Z12Check.v`, `Rule/Z12Inst.v` |
| `theories/Composition/` | class composition, `ZERO12VVerdictDefs.v` (the 43 `V_*`), `ZERO12VVerdictAssembly.v` (`zero12v_top_of_verdicts`), generated `ZERO12VPremises.v` |
| `theories/Composition/Verdicts/` | `Z12DataAll.v` (concrete record), `Z12TopConcrete.v`, generated `Z12Bindings.v` |
| `theories/Harness/Structure/Z12Data/`, `Z12Exports/` | certificate data and the 43 export modules the binding gate reads |
| `theories/Harness/Structure/Z12BindingData.v` | generated selected-head data (`bind_heads --data-out`) and its `.pins.json` |
| `theories/Final/ZERO12VFinal.v` | generated top theorem `zero12v_top` |
| `theories/Harness/NativeExecution/CertLazy/` | early-stopping checker (logical `NativeWorld.Exp.CertLazy`, layer `L-checker`): 86 modules rendered from the shared ProofKit template (`stage_driver.py --lazy --decoder ZERO12V`), the decoder-local `NativeZ12CheckL`, `NativeZ12WalkDefsL`, `NativeZERO12VVerdictDefsL`, the verdict tactic `LazyVerdict` (`lazy_goal`), `LazyIndex`, and the coverage audits `Audit`/`AuditControl`; 618 lazy siblings, each with an equality lemma to its original. Not imported by the audited top closure |

The 43 verdicts are to be checked through the early-stopping checker: each verdict module adds
`From <prefix>.NativeWorld.Exp.CertLazy Require Import LazyVerdict.` and `lazy_goal.` as the first tactic of its
proof; the verdict statements `V_* Z12DataAll` and the top theorem are unchanged (transform `lazy_verdict` in
`../../runs/z12-lazy2/scripts/replay2.py`). Installed 2026-12-02 from the shared template (commit c15b3021) by
`../../runs/z12-root-lazy/`; the coverage gate is part of every rebuild of this directory (commands below).

Commands, from the repository root, with a fresh job directory each time:

```sh
export PATH=<opam switch>/bin:$PATH
export DUNE_CACHE_ROOT=<dune cache directory>
ulimit -s unlimited
R=in-progress-proofs/ffmpeg-zero12v-main
# after adding or changing a module: module map, manifest, recipes; then lint
(cd $R && python3 ../../tools/ffmpeg-main/retarget_decoder_next.py --dest . --refresh)
python3 tools/proof-kit/native_layers.py --root $R
# full root gate (source checks and the four exact audits) in a private build
python3 tools/ffmpeg-main/agent_build.py --job-dir <fresh-job> --exec -- \
  python3 tools/ffmpeg-main/agent_build.py --root $R --name <name> --run -- python3 check.py --verify -j 2
# receipts, build identity, premise block
python3 tools/proofkit-integration/root-finish/finish_root.py --root $R --collect-receipts runs/dune-build/ffmpeg-zero12v-main/<name>/default <fresh-receipt-dir>
python3 tools/proofkit-integration/root-finish/build_identity.py --root $R --build-default runs/dune-build/ffmpeg-zero12v-main/<name>/default --receipt <fresh-receipt-dir>/top-validation.json --output <fresh-identity.json>
python3 tools/ffmpeg-main/top_premises.py --root $R --build-default runs/dune-build/ffmpeg-zero12v-main/<name>/default --build-identity <fresh-identity.json> --check-readme
# regenerate the binding gate (outputs must be fresh files)
PYTHONPATH=tools/proof-kit PROOFKIT_COMPOSITION_WORKSPACE=$PWD python3 -B -m composition.bind_heads \
  --data runs/z12-share-trim/rbind/zero12v.json --exports runs/z12-share-trim/rbind/EXPORTS.root.json \
  --data-out <fresh>/Z12BindingData.v --out <fresh>/Z12Bindings.v
```

Early-stopping checker: coverage gate (both checks required; the clean gate must return 0, the control 1):

```sh
python3 tools/ffmpeg-main/agent_build.py --job-dir <fresh-job> --root $R --name <name> -j 1 \
  assembly/NativeWorld/Exp/CertLazy/Audit.vo assembly/NativeWorld/Exp/CertLazy/AuditControl.vo
python3 tools/proof-kit/lazy_check_audit.py runs/dune-build/ffmpeg-zero12v-main/<name>/default/assembly/NativeWorld/Exp/CertLazy/Audit.compile.log         # 0
python3 tools/proof-kit/lazy_check_audit.py runs/dune-build/ffmpeg-zero12v-main/<name>/default/assembly/NativeWorld/Exp/CertLazy/AuditControl.compile.log  # 1 (413 strict pairs)
```

To discharge a premise at the final campaign: the root-finish baseline `.root-finish-baseline.json` was adopted on
2026-12-02 from the checked identity `../../runs/z12-share-trim/identity.json` (`../../runs/z12-baseline/`); add the
verdict module, land it
with `finish_root.py --land NAME=THEOREM --repin-premise-removal --validate-landing`, refresh, build, re-audit and run `top_premises.py --check-readme`; the top
gate change is a pure premise removal (PLAYBOOK stage 12).
