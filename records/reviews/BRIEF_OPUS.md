You are an independent referee for a mathematics paper on Cameron-Liebler line classes with a partial
Lean 4 formalisation. Read PAPER.md and the Lean sources in Segre/. Do NOT edit any file.

Your remit: MATHEMATICS AND STATEMENTS.
1. Check the mathematical statements: Theorem A, B, C, D and Lemmas 2.1, 3.1, 3.2, 3.3, 5.1, 7.1, 7.2,
   7.5, Proposition 7.6. Are the hypotheses sufficient? Are the displayed identities correct as
   polynomials in q (verify at q = 2 or 3 by hand where cheap)?
2. Check the Lean statements against the paper's lemmas: does each Lean lemma state the same thing as
   the numbered statement it is attached to, or something weaker or stronger? Name the gap.
3. Check the parameter tables of Section 5, 6 and 7 against the modular congruence
   x(x-1)/2 + m(m-x) = 0 mod q+1 and Metsch's bound. Recompute several entries by hand.
4. Check the logic of Section 8 (which exclusions PG(3,8) needs).
5. Flag any circularity: is any proof assuming its conclusion, in particular the moment lemmas whose
   hypothesis is the tuple decomposition?

Return a numbered list of findings: severity (BLOCKER / MAJOR / MINOR), quoted statement, the problem,
the minimal correction. Be adversarial.
