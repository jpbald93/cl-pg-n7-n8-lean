# LAYER 15 — claims about prior art, with locators

Each claim the paper makes about what exists elsewhere, and the locator that supports it. Read at the
gate (`GATE.md`, `SCOUT.md`) before the paper was framed.

| claim in the paper | locator | verdict |
|---|---|---|
| Theorem A was proved in the author's note | Zenodo record 24845110, DOI 10.5281/zenodo.24845110, published 2026-12-04 | TRUE (record read via the Zenodo API, metadata and description) |
| the PG(3,7) and PG(3,8) parameter lists are Gavrilyuk–Matkin's, obtained without certificates | arXiv:1803.10442, §5; PDF read; Gurobi times 16 319 s and 175 442 s printed there | TRUE |
| Gavrilyuk–Matkin leave PG(3,9) open | arXiv:1803.10442, closing section ("the first open case is PG(3,9)") | TRUE |
| Filmus formalised the eventual theorem and the propagation lemmas | arXiv:2606.23465 abstract; GitHub `YuvalFilmus/grassmann-degree-one`, `README.md` formalisation map, `MainTheorem.lean` `theorem_1_2_coordinate` | TRUE (read, not rebuilt) |
| Corollary 1.1, q = 7 part, follows from Theorem A and those results; q = 8 part from Theorem C | Filmus Prop. 4.1 / Lemma 4.2 / Cor. 4.3 as mapped in the repository README; DIMS21 Thm 1.2 | TRUE (dependency, not a new result) |
| Farkas' lemma is classical and not in Mathlib | `grep -rn farkas Mathlib` at the pin: no hit; the convex-cone files are a different development | TRUE as a search result; the paper says "no matching rational certificate-soundness statement was found", not "not formalised anywhere" |
| no Lean formalisation of Cameron–Liebler material exists | GitHub code search (with and without language filter), PaperLib `d81ba30`, atlas-lean, Filmus tree, AFP, HOL Light, Rocq, Mizar | TRUE subject to `SCOUT.md` §4 |
| the q = 9 and q = 11 lists were not found in the literature searched | arXiv `all:"Cameron-Liebler"` (33 papers), Zenodo, web | SEARCH OUTCOME, not a priority claim; subject to the coverage limits of §4 |
| Marshall's (2,5) result in PG(3,9) is CL-adjacent, not a classification | `LeeMarshall1113/ai-math-results`, `results/pg39-type25/README.md` | TRUE |
| Theorem F holds only under Marshall's unrefereed computation that PG(3,9) has no set of type (2,5) | Marshall, software release `pg39-type25` v1.0.1, doi:10.5281/zenodo.24451165 (2026); the paper prints "not refereed" and does not reproduce it | STATED AS A HYPOTHESIS, not a claim of this paper |
