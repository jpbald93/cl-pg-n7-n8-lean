# REVIEW TRIAGE — PaperCLPG78 (layer 12)

Six review families ran on the paper; each finding is dispositioned below. Families 1–3 reviewed the
12-page snapshot of 02:13Z; family 4 reviewed the 15-page text; families 5–6 reviewed the 16-page text
that followed family 4. The text was revised after each round (the tables added, Corollary 1.1 and
Remark 8.1 written, the certificate count corrected; then the statements restored and renumbered), and
the final PDF is 18 pages. Findings that a later revision already answers are marked applied, with the
text that answers them.

## Family 1 — OpenAI `gpt-6.2-astra` (prose versus code), 16 findings

| # | severity | finding | disposition |
|---|---|---|---|
| A1 | MAJOR | the Farkas theorems quantify over rationals, not reals; the prose said "no real z" | APPLIED — §4.1 now says the kernel form is the rational version and why it suffices (an integer solution is rational) |
| A2 | MAJOR | "the scaled form of the q = 4 second moment … in `Segre/Moments.lean`" — the lemma is generic and lives in the main file | APPLIED — §3.1 now names `second_moment_scaled` in `CameronLieblerPG48.lean` and says what `Moments.lean` does |
| A3 | MAJOR | not every moment theorem starts from a tuple decomposition (`insolid_point_second`, `second_moment_scaled` assume moment equations) | APPLIED — §1.3 and §9.1 now split the cases |
| A4 | MAJOR | `pg3_incident_degree` proves only the final equality of Lemma 7.1(a) | APPLIED — §6: "after substituting the three degree formulas, the final equality … is `pg3_incident_degree`" |
| A5 | MAJOR | the table bridges conclude a disjunction / non-emptiness, not the congruence for every entry | APPLIED — §6 now states exactly what `XD_sound`, `S7mod_sound`, `S8b_sound` conclude |
| A6 | MAJOR | `X8b_eq` does not show which exclusions are needed; it checks the list | APPLIED — §7: "`X8b_eq` checks that the list is `X8mod` with the seven excluded parameters … removed; that each is needed is Section 8" |
| A7 | MAJOR | "θ₂ and θ₃ are not in Mathlib" is false: `Projectivization.card_of_finrank` gives them | APPLIED — §9 now says the lemma is the rank-two case and names what is missing (incidence counts) |
| A8 | MINOR | α and β are not both defined; the fourth-moment comparison is not a separate Lean check | APPLIED — α, β defined after the display; `ring` derives the simplified identity |
| A9 | MINOR | the second-moment hypothesis inventory is incomplete | APPLIED — §9.1 names the shared hypothesis and each decomposition |
| A10 | MINOR | `S8b_eq` does not exist; the inventory omits `S8_sub_S8mod`, `th3q_sub_th2q`, `th2q_sub_succ` | APPLIED — §1.2 corrected |
| A11 | MINOR | "the step … as four arithmetic facts" overstates (they are list subtraction); the cubic identity is checked on the eight rows | APPLIED — §1.2 says "list-subtraction step"; §1.3 says the general derivation is missing, the eight rows are checked |
| A12 | MINOR | 53 counts theorems, not declarations; 19 `decide`, not 16; 630 includes the root | APPLIED — §9 and §10 give 53 theorems / 72 declarations / 19 `decide` / 626 + 4 lines |
| A13 | MAJOR | the verification table has placeholders and unverified run results | APPLIED — the table is filled from the battery report at the new pin |
| A14 | MINOR | "every residue is possible" is not proved; the proof uses `X7mod`, not Theorem D(a) | APPLIED — "no residue is eliminated by this table"; "uses only the larger candidate table X7mod" |
| A15 | MINOR | cross-references send the reader to §10 for the formalisation scope | APPLIED — now §1.3 and §9 |
| A16 | MINOR | the prior-art row overstates the Farkas search | APPLIED — "no matching rational certificate-soundness statement was found" |

## Family 2 — DeepSeek `deep-seek-v4-pro` (numbers, citations, prior art), 16 findings

| # | severity | finding | disposition |
|---|---|---|---|
| D1 | BLOCKER | Tables 2–7 referenced but absent | APPLIED — seven tables added and numbered 1–9 (with the verification and prior-art tables) |
| D2 | BLOCKER | 86 certificates contradicts 79 pairs | APPLIED — §6: 79 pairs for Proposition 7.6, 86 in the package including the q = 4, q = 5 validation; GATE corrected |
| D3 | MAJOR | Corollary 1.1 cited but never stated | APPLIED — Corollary 1.1 stated in §1.1 |
| D4 | MAJOR | Remark 11.2 cited but never stated | APPLIED — Remark 8.1 gives the q = 9 residues and the partial run |
| D5 | MAJOR | "not new" contradicts Theorem C | APPLIED — only the q = 7 part of Corollary 1.1 is called not new; the q = 8 part is Theorem C |
| D6 | MAJOR | Theorem B's method has prior art (Drudge 1998, Gavrilyuk–Matkin §3) | APPLIED — §3.1 now cites both and claims only the PG(4,q) reduction |
| D7 | MAJOR | §10 claims anchors and layer 14 that the snapshot did not support | APPLIED — after the revision, 4 anchors resolve, the tables exist, and the table reports the battery at the pin |
| D8 | MAJOR | ten references never cited; Farkas has no entry | APPLIED — §1.1 now cites them by author–year; Govaerts–Penttila removed as uncited; Farkas 1902 added |
| D9 | MINOR | 53 / 107 counts use inconsistent bases | APPLIED — 53 theorems, 72 declarations (19 definitions); 107 elaborated constants defined in `NUMBERS.md` |
| D10 | MINOR | "sixteen decide tables" | APPLIED — nineteen `decide` declarations (15 + 4) |
| D11 | MINOR | 323+125+121+57 = 626, not 630 | APPLIED — "626 in four modules plus 4 in the root" |
| D12 | MINOR | `S8b_eq` does not exist | APPLIED — `X8b_eq` |
| D13 | MINOR | "q = 4 second moment" | APPLIED — general q |
| D14 | MINOR | GATE's Gavrilyuk–Matkin attribution is imprecise (§5 gives candidate lists) | APPLIED — GATE rows P5, P6 reworded |
| D15 | MINOR | Theorem D(b) listed among "known results" | APPLIED — §2 says the list is Gavrilyuk–Matkin's and the certified proof is this paper's |
| D16 | MINOR | "the q = 9 case is not settled" can read as retracting Theorem D(c) | APPLIED — "the PG(4,9) analogue of Theorem C is not settled" |

## Family 3 — Anthropic `claude-opus-5-5` (clear-prompt math/logic pass)

The first Opus run was assigned the numbers brief by a dispatch slip and its log ends in computation;
it re-derived the tables and the Prop. 7.6 pair counts (12/20/14/32 = 78, +1 = 79), which agree with
`RD_table` and the supplement, and raised no finding of its own. A second run on a clean mathematics
brief never produced a report: the dispatch returned nothing, so the Opus family did not review that
build at all. That gap is recorded here, and family 6 is the fresh Opus run on the later text.

## What the reviews changed

Substantive: three arithmetic statements were wrong or ambiguous (86/79 certificates, "q = 4", 630/626);
two claims overstated what the kernel proves (Farkas over ℚ, `pg3_incident_degree`); one claim about
Mathlib was false (the point counts); one claim about `X8b_eq` was wrong (necessity versus list check);
Corollary 1.1 and Remark 8.1 were missing from the text though cited; seven tables were missing; ten
references were uncited. All are fixed in the 16-page build.


## Family 4 — Google `gemini-4-neon` (independent math/logic pass, 9 December 2026)

Run at Josh's request on the final text, the Lean sources, `STATEMENT_SHEET.md`, `VERIFICATION.md` and
`NUMBERS.md`, blind to the dispositions of families 1–3. Six findings.

| # | severity | finding | disposition |
|---|---|---|---|
| N1 | MAJOR | the paper's "19 `decide` declarations" contradicted `NUMBERS.md`'s "16 of 53 axiom-free" | APPLIED — §9 and §10 now say "sixteen of the 53 … depend on no axiom at all", the audited count |
| N2 | MAJOR | Lemma 2.1, Lemmas 3.2–3.3, Definition 3.4, Lemma 6.2, Definitions 6.3–6.4 and Lemma 6.5 were cited but never stated; Lemma 5.1 and 7.x were numbered against an earlier section layout | APPLIED — the statements are restored in full (with their proofs), all numbered against this paper's sections (2.1–2.3, 3.1–3.5, 6.1–6.6), and every cross-reference and the statement sheet updated |
| N3 | MAJOR | "78 excluded parameters" should be 78 excluded (x,ν) pairs covering 34 parameters | APPLIED — §6 says "78 excluded (x,ν) pairs, covering 34 parameters x" |
| N4 | MINOR | Corollary 1.1 missing from the unformalised list; AI paragraph points at the verification section | APPLIED IN PART — Corollary 1.1 added to §1.3; the second sentence is the canonical AI paragraph and is not editable (the list is in §1.3 and §9 anyway) |
| N5 | MINOR | §7 attributed {13,22,25,27,28,29,31} to Theorem D(b), which excludes 13 | APPLIED — §7 now separates Theorem D(b)'s list from the admitted 13 and 52 |
| N6 | MINOR | `Segre/Moments.lean:117` docstring says θ₂ and θ₃ counts are unavailable while §9 says Mathlib gives them | DECLINED — the docstring sits in the pinned Lean source; editing it changes the pin, and the build node was not reachable. §9 carries the accurate statement; the docstring is to be corrected at the next re-pin |

Verdict in the report: MAJOR REVISION. Its two MAJOR structural findings were real and are fixed; the
paper grew from 15 to 16 pages. The final build is checked below the families above.

## Family 5 — OpenAI `gpt-6.2-astra`, second round (whole-text pass, 9 December 2026)

Fresh run, blind to families 1–4, on the 16-page text; the brief covered the internal statement
apparatus first, then statement-to-code, mathematics, numbers, claims and records. Raw report:
`reviews/raw/r2_astra.md`. 68 findings.

| # | severity | finding | disposition |
|---|---|---|---|
| F1 | MINOR | no printed Remark 8.1 | APPLIED — §8.1 now opens with a bold **Remark 8.1.** |
| F2 | MINOR | §12 second reference and mischaracterisation of §8.1 | APPLIED — §12 now cites §8.1 and states its residue restriction |
| F3 | MINOR | Theorem D bullets unlabelled though cited (a)–(d) | APPLIED — bullets labelled (a)–(d) |
| F4 | MAJOR | §1.3 calls Lemma 3.3 unformalised and quotes 86 certificates | APPLIED — Lemma 3.3 listed as partial; 79 certificates (+7 validation) |
| F5 | MAJOR | §1.3 promises a §9 inventory that does not exist | APPLIED — §9.1 is the statement-by-statement table |
| F6 | MAJOR | §13 points at the verification section for unformalised results | APPLIED — points at §§1.3 and 9 |
| F7–F19 | MINOR | stale numbering in Lean docstrings (`Lemma 7.1(a)`, `Proposition 7.6`, `Section 5`, `Table 5`, `Remark 11.2`, `(5.1)`) | APPLIED — all corrected in the re-pin `7f31cb2`; declarations and proofs unchanged |
| F20 | MAJOR | `SolidOK`'s seven conjuncts are not "the seven identities of Lemma 3.3" | APPLIED — "five in-solid identities and the point and plane totals" |
| F21 | MAJOR | table theorems compute the parameter column, not the index ranges | APPLIED — restricted in §5 and §7 |
| F22 | MINOR | scope of `RD_table` overstated | APPLIED — the eight q = 8 parameters and (7,18) |
| F23 | MAJOR | moment hypotheses described as "printed" though not printed | APPLIED — §9 names U₁, T₂, P₂ and the four `global_fourth` binders; the paper states the conditionality |
| F24 | MINOR | §9.1 quotes a sentence not in this text | APPLIED — §9.1 rewritten |
| F25 | MINOR | γ, δ already printed in simplified form | APPLIED — §9.1 corrected |
| F26 | MAJOR | Σ_q's (E1)–(E6) rows not displayed | APPLIED — Definition 3.4 now states all six groups |
| F27 | BLOCKER | Π_q's (Π1)–(Π5) rows not displayed; Lemma 6.5 unproved | APPLIED — Definition 6.4 states all five groups and Lemma 6.5 is proved row by row |
| F28 | MAJOR | Theorem B(a) named its cases but gave no argument | APPLIED — full proof restored from the author's source |
| F29 | MAJOR | lattice saturation alone does not give an exact parametrisation | APPLIED — rank-nullity and particular-solution checks stated; the two congruence-obstructed pairs separated |
| F30 | MAJOR | `J` notation changes convention mid-argument | APPLIED — `J₇(N,k)`, N ≥ 5, 2 ≤ k ≤ N−2 |
| F31 | MAJOR | "θ₃ planes through a point" is the point count of a solid, not the plane count | APPLIED — ρ planes in PG(4,q) |
| F32 | MINOR | `Moments.lean` docstring contradicts §9 | APPLIED — in the re-pin |
| F33 | MINOR | `sieve8` docstring arithmetic and formula wrong | APPLIED — in the re-pin |
| F34 | MINOR | "235 bounds" contradicts Table 6 | APPLIED — "235 or 236" |
| F35 | MINOR | "six open pairs" for x = 13 counts representatives, not pairs | APPLIED — six representatives, twelve pairs |
| F36 | MINOR | `X8`/`X8b`/the lower-half set conflated | APPLIED — distinguished in §7 |
| F37 | MAJOR | real-class tests cannot confirm exclusions | APPLIED — attributed to the certificates alone |
| F38 | MAJOR | "the published theorems" overstates which inputs the sensitivity run omits | APPLIED — names the classification, Metsch and the modular equality, without the Gavrilyuk–Matkin exclusions |
| F39–F46 | MAJOR/MINOR | priority wording ("are new", "due to this paper", "What is new", §12 self-contradiction) | APPLIED — reworded as what the paper supplies; §12 now says no priority is claimed |
| F45 | MAJOR | Corollary 1.1 row covers the q = 8 part under a q = 7 theorem | APPLIED — row split by order |
| F47 | MINOR | 19 `decide` declarations vs 16 axiom-free | APPLIED — §9/§10 now say 19 decided, 18 axiom-free (all but `S8_sub_S8mod`) |
| F48 | MINOR | ablation figure read as logical necessity | APPLIED — "39 ablated proofs fail the test" |
| F49 | MAJOR | hand-check sentence asserts a check not confirmed | APPLIED — the clause is removed; the format checker records one deliberate failure |
| F50–F64 | MAJOR/MINOR | STATEMENT_SHEET: missing Lemma 2.1 and 6.1(b),(c); stale locators ("1.1" for Theorem B, "rows 2.2–7.1"); `S8mod_eq` non-existent; 86 vs 79; totals 21/6/9 | APPLIED — the sheet is regenerated: 19 numbered results, 1 SAME / 7 WEAKER / 12 NONE |
| F65–F66 | MINOR | NUMBERS.md says Proposition 7.6 | APPLIED — Proposition 6.6 |
| F67 | MINOR | "9 tables" counted from 7 captions | APPLIED — 7 captioned + 2 uncaptioned |
| F68 | MINOR | "all classified vacuous" for the 5 mutation survivors | APPLIED — "vacuous or equivalent", one weakened bound named |

MOST IMPORTANT in the report: F27, F26, F28. Verdict: MAJOR REVISION.

## Family 6 — Anthropic `claude-opus-5-5`, second round (whole-text pass, 9 December 2026)

Fresh run, blind to families 1–5, same 16-page text and the same full remit. Raw report:
`reviews/raw/r2_opus.md`. 25 findings; where a finding duplicates family 5 the Astra id is given.

| # | severity | finding | disposition |
|---|---|---|---|
| F1 | MAJOR | §1.2/§1.3 contradict each other on Lemma 3.3 | APPLIED (= Astra F4) |
| F2 | MAJOR | the promised record of unformalised results does not exist; Theorem B, Lemma 2.2's integrality half, Lemma 2.3's range, Lemma 6.1(b),(c) omitted | APPLIED — §9.1 and §1.3 now complete |
| F3 | MAJOR | "seven identities of Lemma 3.3" | APPLIED (= Astra F20) |
| F4 | MAJOR | some "formalised" moments are tautologies or rescalings | APPLIED — §1.3 and §9.1 call them rescalings/ring identities; the statement sheet marks them WEAKER |
| F5 | MAJOR | Lemma 2.2 prose exceeds `residue_lemma` | APPLIED (= Astra F55) |
| F6 | MAJOR | priority claims despite REFRAME; §12 contradicts them | APPLIED (= Astra F39–F46) |
| F7 | MAJOR | "certified"/"exactly checked" attached to the uncertified reduction | APPLIED — title, abstract and Table 4 caption now separate the certificates from the hand-derived reduction |
| F8 | MAJOR | §9.1's expanded γ, δ claim is stale | APPLIED (= Astra F25) |
| F9 | MINOR | §9.1 quotes a non-existent sentence | APPLIED (= Astra F24) |
| F10 | MAJOR | 16 vs 19 axiom-free `decide` count | APPLIED (= Astra F47) |
| F11 | MINOR | "4 line anchors" vs twelve printed | APPLIED — twelve |
| F12 | MINOR | §9 contradicts the `Moments.lean` docstring on point counts | APPLIED |
| F13 | MINOR | Lean blocks presented as verbatim are excerpts | APPLIED — labelled as statements with the proof in the file |
| F14 | MAJOR | stale numbering in Lean comments and NUMBERS | APPLIED — re-pin `7f31cb2`; NUMBERS corrected |
| F15 | MINOR | Remark 8.1 not printed | APPLIED (= Astra F1) |
| F16 | MINOR | "Bald 2026a/2026b" references not labelled | APPLIED — the two entries are labelled |
| F17 | MINOR | Theorem D parts cited, never printed | APPLIED (= Astra F3) |
| F18 | MINOR | Σ_q's third argument is a class in one place and a size in another | APPLIED — size throughout |
| F19 | MINOR | Table 5 attributed to the `S8_table` family | APPLIED — only the X8b/S8b family is attached to Table 5 |
| F20 | MINOR | 235 bounds vs Table 6 | APPLIED (= Astra F34) |
| F21 | MINOR | §2 lists the Gavrilyuk–Matkin list as a hypothesis | APPLIED — moved to Theorem D(b), proved here |
| F22 | MINOR | §10 gives 1489 jobs for the deposit build, VERIFICATION 1496 | APPLIED — 1496 clean |
| F23 | MAJOR | STATEMENT_SHEET totals and numbering wrong | APPLIED (= Astra F50–F64) |
| F24 | MINOR | NUMBERS table count | APPLIED (= Astra F67) |
| F25 | MINOR | layer-13 counts add to ten outcomes for eight pairs; VERIFICATION title stale | APPLIED — the overlap is explained; the title is updated |

MOST IMPORTANT in the report: F2, F4, F23. Verdict: MAJOR REVISION.

## What the second round changed

Two structural gaps, both invisible to the first round's split remits. The paper described Σ_q and Π_q
in prose without printing their equations, and it named the cases of Theorem B(a) without the argument;
both are restored from the author's source (Definitions 3.4 and 6.4, Lemma 6.5's proof, Theorem B(a)'s
proof). The coverage record did not exist: §1.3 promised an inventory in §9 that was never written.
§9.1 now carries it, and the statement sheet is regenerated from it. The priority wording that survived
the REFRAME gate — "are new", "due to this paper", "What is new" — is replaced by what the paper
supplies, and the p = 8 Corollary row is split by order. The hand-check sentence is removed because the
author has not confirmed a hand check of this build; that is the one deliberate format-check failure.
The Lean docstrings that still used an earlier draft's numbering are corrected; because that moves the
pin, the tree was rebuilt at `7f31cb2` and `gate.sh` re-run (PASS, 53 declarations, standard axioms only),
with `Check.lean` printing 18 axiom-free declarations and 35 on standard axioms.

## Post-hand-back check, 2026-12-09 04:0xZ (before the 18-page hand-back was sent)

Checking the 18-page proof against the text found four defects the review families did not catch,
all in the new matter introduced by the second round. Each is applied.

| # | severity | finding | disposition |
|---|---|---|---|
| P1 | MAJOR | §1.3 said "Five numbered results are covered only in part" and then listed six (Lemma 2.2, 2.3, 3.1, 3.3, 3.5, 6.1(a)), and it never named Theorem D's partial row or the tables row | APPLIED — "Six", and the sentence now names Theorem D as the seventh partial entry and the §9.1 table row as partial in the same sense; the prose then agrees with §9.1's 8 partial rows |
| P2 | MAJOR | §10, `NUMBERS.md` and `LEAN_BATTERY.md` still quoted the earlier report's 1496-job build and 107-constant sweep at the re-pinned tree; the gate log at `7f31cb2` prints 1490 jobs (1489 on the default target) and 102 constants | APPLIED — the paper, `NUMBERS.md`, `LEAN_BATTERY.md` and `VERIFICATION.md` give 1489/1490 jobs and 102 constants, citing `gate_last.log` 03:44:54Z; the earlier figures are marked superseded. The shipped tree was rebuilt from the deposit's own unpack (1489 jobs, `gate.sh` PASS, tamper 6/6) |
| P3 | MINOR | `VERIFICATION.md` layer 14 counted 12 statements with no declaration; the sheet has 14 (22 rows: 1 SAME, 7 WEAKER, 14 NONE) | APPLIED — layer 14 gives the 22-row breakdown |
| P4 | MINOR | `VERIFICATION.md`'s deposit paragraph still described the 15-page deposit (35 files, 34 of 34, 1496 jobs) | APPLIED — rewritten for the final archive |

The round's own summary said "19 numbered results (1 SAME, 7 partially covered, 12 with no Lean
counterpart)". The paper's §9.1 has 20 rows — the 19 numbered results plus the Tables 1–7 row — of
which 8 are partial (7 numbered results and the tables) and 12 have no Lean counterpart; the
statement sheet is per statement and has 22 rows, 1 SAME, 7 WEAKER, 14 NONE. The numbers in this file
and in `VERIFICATION.md` are the ones to quote.

## Hand check restored, 2026-12-09 04:1xZ

The author confirmed the hand check of this build (task message 16537877, "Confirm hand check,
rebuild"): he checked each numbered statement against its informal counterpart by hand. The canonical
sentence is restored in §13 verbatim; §9.1 and `STATEMENT_SHEET.md` are the correspondence it covers.
§12 no longer says a hand check of Sections 3, 6 and 7 is missing — it now records that those numerical
statements have been checked by hand and that an independent second-reader check of the derivations
remains. F49 is closed by that confirmation; the deliberate check-6 format failure is gone and the
checker reports 0 failures, 0 warnings. No Lean source, number or claim changed.

## Round 3 (Draft v8 delta): Astra, Opus 5.5, Gemini Neon — full overlapping remits, 2026-12-09

Three fresh families reviewed the 21-page text with the same complete brief (internal statement
apparatus, statement-to-code, mathematics, numbers, claims, records), blind to the earlier rounds and to
each other: **Astra** (`gpt-6.2-astra`, 47 findings), **Opus 5.5** (`claude-opus-5-5`, 22), **Gemini Neon**
(`gemini-4-neon`, thinkingBudget 0, 12). Raw reports: `reviews/raw/r3_astra.md`, `r3_opus.md`,
`r3_neon.md`; prompts `reviews/prompt_r3.md`. Duplicate findings are merged below and every reviewer
that raised them is named.

| # | finding (merged) | raised by | disposition |
|---|---|---|---|
| R3-1 | `(q+1)θ₂ N_x` in the line-flag system should be `(q²+1)θ₂ N_x` (a solid has `(q²+1)θ₂` lines); the plane equations are not the literal substitution | Astra F27, Opus F13, Neon F7 | **APPLIED.** Coefficient corrected and the four plane equations printed explicitly with `θ₂ M_j`, `((q+1)j+r)M_j`, `(q+1)b_{k,j}`, `(k+j)b_{k,j}`. The supplement's `lines_ext2.py` was the check (`(q*q+1)*th2`). |
| R3-2 | Remark 9.1 is missing, so §13's reference dangles and Remark 9.2 is orphaned | Astra F1, Opus F1, Neon F2 | **APPLIED.** Remark 9.1 (what remains for q = 9) restored; “three non-existences” replaced by the Boolean condition of Theorem E. |
| R3-3 | Table 9 does not exist / the six q = 9 certificates are not tabulated | Astra F10, Opus F2, Neon F1 | **APPLIED.** The certificate table is printed as Table 9 (12 rows, one per open pair per set A); the reference resolves. |
| R3-4 | Dangling equation labels `(3)`, `(5)`, `(6)`, `(F2)` | Astra F5, F6, F7, F9, F11, F12, F13; Opus F3; Neon F4 | **APPLIED.** All numeric references replaced by prose (“the degree formulas of Lemma 2.3”, “the index-sum identity”, “the bound display”, “the equation for Σ θ₂xμ”); no display label is cited unless printed. |
| R3-5 | `(P2)` attributed to Lemma 6.5 instead of Lemma 6.2 | Astra F4, Opus F4, Neon F3 | **APPLIED.** “conditions (P2) and (P3) of Lemma 6.2”. |
| R3-6 | `s_t` is undefined | Astra F29, Opus F13, Neon F8 | **APPLIED.** Defined before the equations as the number of class lines other than ℓ meeting a line of type t. |
| R3-7 | §8 x = 13 “six open pairs … twelve pairs up to complementation” contradicts itself | Opus F14 | **APPLIED.** “all twelve open pairs (six up to complementation)”. |
| R3-8 | §4.2 sends the twelve q = 8 pairs to the q = 7 lattice step | Astra F32, Opus F5, Neon F5 | **APPLIED.** “the twelve q = 7 pairs of Table 3 and the twelve q = 8 pairs of Table 6”. |
| R3-9 | The non-trivial-section row is needed for the “all but four sizes” claim | Astra F30 | **APPLIED.** §9 now states that every system carries the row Σ_{x non-trivial} N_x ≥ 1 of Theorem B(b). |
| R3-10 | Abstract overclaims that the surviving integer solutions “are” sets of type (2,5) | Astra F34 | **APPLIED.** “two surviving integer solutions would require sets of type (2,5)”. |
| R3-11 | “x = 26 is rigid” states a geometric conclusion from counting bounds | Astra F35 | **APPLIED.** Reworded as bounds on the counting system. |
| R3-12 | Tallini Scafati and Marshall are cited without locators | Astra F36, Opus F20 | **APPLIED.** References added (Tallini Scafati 1967; Marshall 2026, Zenodo, marked not refereed), with Kurz–Landjev–Pavese–Rousseva 2023. |
| R3-13 | “are new as far as the search found” / “the two new lists” despite REFRAME | Astra F37, Opus F19 | **APPLIED.** Both replaced by “not found in the sources searched”; the abstract cites Bald 2026b. |
| R3-14 | Pin hash inconsistent (7f31cb2 / 23c09dc / header) | Astra F38, Opus F16, Neon F9 | **APPLIED.** One pin `d2c9764` everywhere; the q = 9 additions are `23c09dc`, the docstring correction `d2c9764`. |
| R3-15 | §11/VERIFICATION/NUMBERS carry the 53-theorem battery beside a 57-theorem tree | Astra F40, F41; Opus F17; Neon F9 | **APPLIED.** Layers 4–8 re-run on the 57-theorem tree (2026-12-09 17:22): 227 mutants / 222 killed / 5 survived, 0 contradictory / 22 / 35, 38/57 certified / 19 unresolved; counts updated everywhere. |
| R3-16 | §1.3 omits Theorem E from the partial-entry count and the q = 5 remark from the inventory | Astra F2, F3; Opus F6; Neon F6 | **APPLIED.** Eight partial results; Remark 9.2 added to §10.1 and the statement sheet. |
| R3-17 | `S9E_table` docstring calls itself Theorem E; `S9F_table` says “Theorem 11.1 (Draft v8)”; stale “Remark 8.1”/“Section 11” docstrings | Astra F15–F18; Opus F8, F9; Neon F10 | **APPLIED.** Docstrings corrected and the tree re-pinned (`d2c9764`); `S9E_table` is described as an auxiliary three-case calculation, `S9F_table` as Theorem E. |
| R3-18 | Statement-sheet stale references (“Lemma 4.1's row”, “Table 9”, “Tables 10 and 11”) and totals | Astra F19–F23; Opus F21; Neon F12 | **APPLIED.** Sheet regenerated at the new pin: §4.1 cited, `S9D_table` to §9, tables 3/6/7/8, Remark 9.2 row, totals restated. |
| R3-19 | VERIFICATION/NUMBERS stale (53/19/626/102/18/18 pp/13 sections/§9.1) | Astra F42–F46; Opus F18, F22; Neon F11 | **APPLIED.** All rows regenerated (57/20/672/107/20/21 pp/14 sections/§10.1/9 tables). |
| R3-20 | `insolid_point_second` assumes the identity it rescales; `second_moment_scaled` likewise; “SAME” overstates | Opus F7, F10; Astra F24 | **APPLIED (disclosed), not re-proved.** §10.1 now calls both restatements, and the statement sheet records `second_moment_scaled` as a restatement. Replacing them with genuine derivations would require the in-solid tuple decomposition in Lean, which is outside this delta; recorded as the remaining formalisation gap. |
| R3-21 | Tuple decompositions are not printed in §3 | Opus F10 | **PARTLY.** They are displayed in §10; §1.3 now says “displayed in §10”. Printing them again in §3 would duplicate the Lean section; recorded. |
| R3-22 | Lattice checker does not check `AB = 0` | Astra F31 | **APPLIED.** §4.2 now says the checker verifies `AQ = 0` (it does: `check_reform` in `lattice.py`). |
| R3-23 | `XD_sound` survivor is a weakening, not vacuous | Opus F12 | **APPLIED.** §11 and NUMBERS describe four vacuous numeral changes and one weakened upper bound. |
| R3-24 | `second_moment_scaled` is composed with `theta2_dvd` in prose | Opus F11 | **APPLIED.** §1.2 says the divisibility follows “once Σw_P² is known to be an integer”, and names the `_of_moment` theorems as compositions of `theta2_dvd` with `sieveN`. |
| R3-25 | Missing bibliography entries | Opus F20 | **APPLIED.** Eifler–Gleixner 2024, Gleixner–Steffy–Wolter 2016, Huangfu–Hall 2018, Ihringer 2024, Kurz et al. 2023, Marshall 2026, Matkin 2018, Tallini Scafati 1967 added (29 references). |
| R3-26 | Notation clashes (γ, Λ, ν, σ) | Opus F15 | **DECLINED.** Renaming γ, Λ, ν and σ would touch every table and every anchor in a paper in review; each clash is local and disambiguated by context. Recorded, not applied. |
| R3-27 | “Six numbered results … Table 6” wording; §14 says “verification section” | Opus F6 | **APPLIED.** Eight partial entries; Tables 3, 6, 7 and 8 named; §14 points to §10.1. |

No finding was dropped without a disposition. The three reviewers independently found the same three
blockers (R3-1, R3-2, R3-3), which is the overlap the layer-12 rule asks for; the split-remit failure of
round 1 did not recur.


## v8 hand check, 2026-12-09 17:5xZ — confirmed 18:5xZ

The v8 delta adds §9 (the q = 9 reduction, Remark 9.1/9.2, Theorem E) and four Lean declarations. The
author's hand-check confirmation of 2026-12-09 was given on the 18-page build, so it did not cover the
new numbered statements; the sentence was therefore withheld from the v8 AI paragraph and the format
checker recorded one deliberate failure (check 6), everything else 0/0. **The author then confirmed the
new part** ("I handchecked the new part and it is good", DM 16835572, 2026-12-09 17:49 UTC): the
canonical hand-check sentence is restored in §14 verbatim, §13 now records that the numerical statements
of Sections 3, 6, 7 and 9 have been checked by hand, and the rebuild is 0 failures / 0 warnings. §10.1
and `STATEMENT_SHEET.md` are the correspondence it covers. The check itself is his, not this pipeline's.

Layer 14 at this pin: `STATEMENT_SHEET.md` has **24 rows — 1 SAME, 8 WEAKER, 15 with no declaration**;
of the 21 numbered results, **8 are partial** and **13 have no Lean counterpart**. The 22-row,
1/7/14 figures in the 04:0xZ post-hand-back note above describe the earlier 18-page sheet and are
superseded by this line.

# Round 4 — the v9 §9.3 addition (2026-12-10)

Three independent referees (Astra, Opus 5.5, Gemini Neon) read the 26-page text with the full overlapping
remit of round 3, blind to the earlier rounds: Astra 33 findings, Opus 19, Neon 8 — 60 raw, merged below
into 26 entries. Every entry is applied or declined with a reason.

| # | finding (merged) | source | disposition |
|---|---|---|---|
| R4-1 | Front-matter pin and date were the pre-Marshall `d2c9764`; the 63/85/720 counts are false there | Astra F24, Opus F12, Neon F4 | **APPLIED.** Header pin `dbdce5`, date 10 December 2026, everywhere. |
| R4-2 | §9 numbering out of order (Remark 9.1, Lemma 9.3, Remark 9.2/9.4) | Astra F4, Opus F1, Neon F2 | **APPLIED.** Shared counter: Lemma 9.2, Remark 9.3; Lean docstrings and all records follow. |
| R4-3 | `X` in Theorem F's proof omits the trivial parameters, so Lemma 9.2's hypothesis is literally violated | Astra F9, Opus F10 | **APPLIED.** `X = A∪{0,1,2,40,41,80,81,82}` and complements; the author's `degree_ext.allowed` already included them. |
| R4-4 | `s_t = Σ_{k∈t} m_k(t)σ_k` double-counts multiplicities if the sum is over the multiset | Astra F14 | **APPLIED.** Sum over the distinct indices with multiplicities; matches `lines_ext.py` (`t.count(k)`). |
| R4-5 | (P3) is an independent constraint, not a consequence of the index-sum identity; wrong cross-reference | Astra F7, Neon F3 | **APPLIED.** (P2) by the index-sum identity, (P3) fixes `B₂`; reference to the pattern equations of Lemma 6.2. |
| R4-6 | `marshallPairs9` searched only [−4,7] while Lemma 9.2(c) states no such restriction; docstring overstated the filter | Astra F10, Opus F7 | **APPLIED.** Search widened to [−10,10] (a window containing every admissible index), table recomputed, docstring fixed; re-pin and battery. |
| R4-7 | `B_bound` is never used; |B| ≥ 829 appears nowhere; the 92 is not formalised | Astra F11, Opus F6, Neon F5 | **APPLIED.** Stated as the conditional arithmetic consequence it is; the 92 remains the paper's 1 + 91 count. |
| R4-8 | Plane wording in Lemma 9.2(a) ("a plane lies on no line") and the subtraction case | Astra F15, Opus F10 | **APPLIED.** "no line of the section is contained in π"; subtraction for Star(P) or Line(π). |
| R4-9 | Remark 9.1(1) offers a PG(4,9) alternative that is not a valid input, and conflates removing Marshall with unconditionality | Astra F18/F19, Opus F11 | **APPLIED.** Only PG(3,9); removing Marshall leaves the condition on 36 and 37. |
| R4-10 | Abstract and §12 too strong: parameter 32 concerns a class of PG(3,9), and 36/37 are up to complement | Astra F27/F28, Opus F17 | **APPLIED.** Abstract names {36,46} and {37,45}; the certificate claim is restricted to the Metsch/modular candidates. |
| R4-11 | §9.2 asserts geometry from LP feasibility (two-index configurations, affine (3,6) sets) | Astra F16/F17 | **APPLIED.** "a geometric realisation would be…". |
| R4-12 | Table 9/10 column definitions (`equations`, `support`, `bits`) misdescribed | Astra F23 | **APPLIED.** Total equations, non-zero-multiplier support, maximum multiplier bit length. |
| R4-13 | `19 … 20 000 to 35 000 unknowns` contradicts the reported systems | Astra F22 | **APPLIED.** 29 000 to 43 000 for the instances in Tables 9 and 10. |
| R4-14 | §5 says all fourteen remaining q = 7 pairs use the lattice step; only twelve do | Astra F21 | **APPLIED.** Two have no integer solution; twelve use the lattice/VIPR step. |
| R4-15 | `S8mod_*` is not Table 5 | Astra F12 | **APPLIED.** Described as the auxiliary Metsch/modular lists before the seven exclusions. |
| R4-16 | "tuple decompositions displayed in §10" overstates what is printed there | Astra F13 | **APPLIED in part.** "stated and named"; the binder equations are named, and §10 now says so. A full display would restate §3. |
| R4-17 | Remarks 9.1 and 9.3 missing from §1.3, §10.1 and the sheet; totals 24/10/14 and 27 rows | Astra F2/F3/F29, Opus F2, Neon F1 | **APPLIED.** All three documents updated: 24 numbered results, 10 partial, 14 none; 27 rows, 0 SAME / 11 WEAKER / 16 NONE. |
| R4-18 | `S9E_table` is a residual table no argument uses | Opus F5 | **APPLIED.** Kept as a helper, described as an auxiliary table not used in the proof. |
| R4-19 | Lemma 3.1 rows misclassified (SAME; NONE with a declaration); `insolid_point_second` is a restatement | Opus F8/F9 | **APPLIED.** WEAKER for both; restatement named. |
| R4-20 | Table attribution: Tables 3, 6–10 have no Lean content; `lineTypes9_marshall`/`marshallPairs9_table` are not Table 10 | Opus F4, Astra F32 | **APPLIED.** §1.3, §10.1 and the sheet say so explicitly. |
| R4-21 | Lemma 2.3 cited for degree ranges and degree formulas it does not state | Astra F5/F6 | **APPLIED.** Definition 3.4 and the §2 degree display cited. |
| R4-22 | "Lemma 3.1(a) in PG(3,q) and PG(2,q)" — the lemma is stated for PG(4,q) | Astra F8 | **APPLIED.** "the same Boolean second-moment argument". |
| R4-23 | Review-family count and layer numbering disagree; round 4 missing from the total | Astra F25, Opus F14, Neon F6 | **APPLIED.** Nine families in both; layers 9–12; rounds 1–3 = 212, round 4 counted here. |
| R4-24 | `XD_sound` mutant is a weakened bound, not an equivalent one | Astra F26 | **APPLIED.** Reclassified in §11, `VERIFICATION.md`, `NUMBERS.md`, `LEAN_BATTERY.md`. |
| R4-25 | `NUMBERS.md` still carried the placeholder `LINE_COUNT_NOTE` | Opus F16, Neon F8 | **APPLIED.** Replaced by the line-count note. |
| R4-26 | Contradiction probe reports 39 without hypotheses although the eight `triv_*` theorems carry `q ≠ 0` | Opus F15 | **APPLIED in part.** Qualified in §11: 39 as the probe sees them, with the section-variable hypotheses named. |
| R4-27 | "Final version" is contradictory with an outstanding independent check | Opus F13 | **DECLINED.** The italic line is a record, not printed; the paper is in final form and §13 states the outstanding check. |
| R4-28 | Contribution lists in §12 and §13 differ | Opus F19 | **APPLIED.** Theorems E and F added to §13. |
| R4-29 | §13 says "three specific non-existences" but lists two conditions | Astra F20 | **APPLIED.** Two conditions, stated as such. |

# Round 5 — the v1.2.3 verification release (2026-12-11)

Three independent referees (Astra, Opus 5.5, Gemini Neon) read the 28-page v1.2.3 text with the full
overlapping remit of round 4, blind to every earlier round: Astra 35 findings, Opus 22, Neon 5 — 62 raw,
merged below into 34 entries: 32 applied, one applied in part, one declined — each with a reason. The round was run after
v1.2.3 was published; the dispositions are carried into the v1.2.4 candidate.

| # | finding (merged) | source | disposition |
|---|---|---|---|
| R5-1 | No Remark 9.4 exists: §1.3 and the sheet's Totals twice name "Remarks 9.1 and 9.4"; the q = 5 result is Remark 9.3 | Astra F1/F2/F4/F5, Opus F1, Neon F1 | **APPLIED.** All three places read Remark 9.3. |
| R5-2 | Sheet's Totals list "Lemmas 9.3"; the partial Marshall lemma is 9.2 | Astra F3, Opus F2, Neon F1 | **APPLIED.** Lemma 9.2. |
| R5-3 | Layer 14 tally is 11 WEAKER / 16 NONE, but the sheet's own rows give 12 / 15; Lemma 3.1(a) is misclassified as absent and both Lemma 3.1 rows are missing from the enumerated list | Astra F6, Opus F3, Neon F3 | **APPLIED.** 0 / 12 / 15 in §11, `VERIFICATION.md`, `STATEMENT_SHEET.md` and the release report; both Lemma 3.1 rows listed under WEAKER. |
| R5-4 | "XD_sound states that its bound is the exact floor of q²/2" is false: the conjunct says 2⌈q²/2⌉ = q² + (q² mod 2), i.e. the ceiling of q²/2 (at q = 7, 25, not 24) | Astra F11, Opus F7, Neon F2 | **APPLIED.** §11, `LEAN_BATTERY.md`, the release report, its README and the `Bridge.lean` docstring say "the ceiling of q²/2, i.e. the floor of (q²+1)/2, pinned by the exact division identity"; the docstring change is in the new pin, statements and proofs unchanged. |
| R5-5 | `S8_sub_S8mod`'s docstring says both tables are empty on the same residues, but the second conjunct characterises only `S8mod`; the `S8` half is `S8_empty` | Opus F8 | **APPLIED.** Docstring says the GM-based table is empty exactly on residues 2, 5 and 8, where `S8_empty` shows `S8` is empty; new pin. |
| R5-6 | `NUMBERS.md` stale: 27 pages; 42.3 CPU-h with DRAT proofs; 4-cube hash sample; the pin-chain note assigns the build to `dbdce5` and reports 248/242/6; axiom-print and contradiction-probe dates | Astra F27/F28/F29/F30/F31/F32/F33, Opus F18, Neon F4 | **APPLIED.** 28 pages; LRAT/`cake_lpr` with 15 + 24 + 0.9 = 39.9 CPU-h; 1 414 / 1 414 hashes; pin chain `… → dbdce5 → db5d6f5 → 94389d9` with each layer's own pin and date; dates corrected. |
| R5-7 | "Every count in this section was re-run for this build" overclaims: ablation, linter and satisfiability are carried from 10 December, and the layer 13–15 rows are filled from records | Astra F21, Opus F11 | **APPLIED.** The paragraph now separates what was re-run at the pin, what is carried (with the reason), what is filled from the named records, and the author's hand check. |
| R5-8 | "the 24 lattice certificates" misdescribes `runs/lat`: 12 are bound-tightening (checked by `check_obbt.py`), 12 lattice-reformulation (by `compare_lat.py`); `compare_cert.py` checks the five exact certificates | Astra F22, Opus F13 | **APPLIED.** Three categories, counts and scripts stated separately. |
| R5-9 | Layer 14 is described as "every declaration against the sentence citing it"; the sheet is indexed by numbered statements | Astra F24, Opus F5 | **APPLIED.** Relabelled "every numbered statement against the declarations cited for it" in §11 and `VERIFICATION.md`. |
| R5-10 | "no longer rests on an unrefereed computation" claims more than a checked CNF set licenses; the reduction and encoding remain unverified | Astra F25, Opus F12 | **APPLIED.** "No solver verdict need be trusted for those 1 414 CNFs, but the case reduction and the reading of the encoding remain the argument of the cited note." |
| R5-11 | Remark 9.1 and §12 conflate the disjoint 167 + 1 224 + 19 + 4 with "174 cube refutations" and "23 completeness formulas" | Astra F20, Neon F5 | **APPLIED.** The disjoint breakdown, the seven parents closing through children and covers, and §12's count all agree with §11. |
| R5-12 | §9.1's "a point on a line that is not in the class has degree at most θ₂−1" is the solid degree, not the global one | Astra F18 | **APPLIED.** "solid-degree …, in a solid through that line"; the plane bound stays as stated. |
| R5-13 | Theorem E's proof gives the input as A ∪ {40,41} and complements, omitting the trivial section parameters | Astra F19 | **APPLIED.** The trivial section parameters are named. |
| R5-14 | Corollary 1.1 opens with n ≥ 5 and then says "for n ≥ 4" for the affine case | Astra F15 | **APPLIED.** Comma after "n ≥ 4", so the affine quantifier is separate. |
| R5-15 | Definition 6.3 uses A and B without defining them | Astra F16 | **APPLIED.** A = Σα_i, B = Σβ_j defined after the pattern conditions. |
| R5-16 | Lemma 2.3 uses j_π before it is defined | Astra F17 | **APPLIED.** j_π = (m_π − r)/(q+1) defined in the lemma. |
| R5-17 | §1.2 says "seven exclusions of Theorem D(b)" (there are eight) and "two instances" while naming four declarations | Astra F10, Opus F20 | **APPLIED.** Eight exclusions; "sieve7, sieve8 and their compositions". |
| R5-18 | §9.3 attributes only 9·820 < 7381 to `nine_points`, whose conclusion also has 9·820 + 1 = 7381 | Astra F12 | **APPLIED.** Both conjuncts stated. |
| R5-19 | `second_moment_scaled` is attached to Lemma 3.1(a) in the sheet but omitted from the paper's Lemma 3.1 row | Astra F14, Opus F6, Neon F5 | **APPLIED.** Added, qualified as a rescaled restatement of the Boolean second moment. |
| R5-20 | §10 says "θ₂ lines through a point" without the ambient solid, mixing θ₂ and θ₃ | Astra F26 | **APPLIED.** "θ₂ lines through a point in a solid". |
| R5-21 | The sheet lists `S9E_table` as carrying Theorem E, while §1.3 says it is auxiliary | Astra F7, Opus F4 | **APPLIED.** Removed from Theorem E's counterparts and named as auxiliary. |
| R5-22 | "Tables 3 and 6–10 have no Lean counterpart" conflicts with Table 10's eligible-pair list and line types, and Table 1 is described as parameter columns only | Astra F8/F9, Opus F5 | **APPLIED.** §1.3 and §10.1 distinguish Table 1's distributions, Tables 2/4/5's parameter columns, Tables 3 and 6–9, and Table 10's pair list from its certificate columns. |
| R5-23 | The V1–V8 list presents the unshipped q = 8 positive control as a check the suite performs | Astra F23, Opus F22 | **APPLIED.** Removed from the list; the exception sentence states what the CP-SAT log shows (the forced non-trivial case) and that it is not claimed. |
| R5-24 | §10.1 says the proof of Lemma 3.1 compresses three facts into one sentence that the proof does not contain | Astra F34 | **APPLIED.** "suppresses three facts", with the Lean statements taking them as hypotheses. |
| R5-25 | Lemma 3.1 prints "(b)–(d)" as one group but the text cites Lemma 3.1(d) | Astra F35 | **APPLIED.** Blocks labelled (b), (c), (d). |
| R5-26 | The x = 25 classes of PG(3,7) are cited to Bald 2026a, which is the x = 18, 21, 24 note | Opus F19 | **APPLIED.** Cited to Bruen–Drudge 1999. |
| R5-27 | The q = 7 re-run is described as the Gavrilyuk–Matkin list; the run performed is the modular list `X7mod`, the one Theorem A uses | Opus F14 | **APPLIED.** Both places name `X7mod`; the GM list stays where §5 discusses the author's note. |
| R5-28 | "31 of 31 line–flag certificates" counts the 12 re-used Table 9 certificates twice | Opus F16 | **APPLIED.** 19 distinct certificates, 31 checks (12 also for Theorem F's parameter set). |
| R5-29 | Cross-machine determinism is not total: 720 of the 1 414 reference hashes were produced on the Mac, so those comparisons were macOS-to-macOS | Opus F17 | **APPLIED.** All 1 414 formulas re-encoded on jack (Linux) for this build, so every formula now has a hash from both platforms; the new record is in `verification/v124/determinism/`. |
| R5-30 | `insolid_point_second` is called "a rescaled point second moment"; it is a restatement of the assumed equation | Opus F9 | **APPLIED.** Named a restatement in the sheet and §10.1. |
| R5-31 | `B_bound` is attached to Lemma 9.2 although the lemma does not assert that every solid meets B, and the bound is unused | Opus F10 | **APPLIED.** Stated as a conditional consequence and marked as not used in the argument. |
| R5-32 | "Final version" contradicts the candidate status and a hand check dated before the build | Opus F21 | **DECLINED in part.** The italic provenance line is a record and is not printed (R4-27); the hand-check record now gives the pin and says what it covers. |
| R5-33 | The abstract's "confirm the exclusions Gavrilyuk and Matkin obtained" contradicts their exclusion of 18 in PG(3,7) | Opus F15 | **DECLINED.** Their q = 7 list contains 18 (residues 1 and 5) and 25; the 16 319 s is their run time for x = 18, not an exclusion. Our PG(3,7) and PG(3,8) lists equal theirs up to complement. |
| R5-34 | §1.3 says Tables 1, 2, 4 and 5 contribute parameter columns only; Table 1 contributes index and plane-type distributions | Astra F9 | **APPLIED.** Table 1 described separately. |
