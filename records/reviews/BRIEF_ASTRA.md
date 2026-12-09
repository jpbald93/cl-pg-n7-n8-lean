You are an independent referee for a mathematics paper that carries a partial Lean 4 formalisation.
Read PAPER.md (the full text), paper.pdf if useful, and the Lean sources in Segre/. Do NOT edit any file.

Your remit: PROSE VERSUS CODE. Every sentence of the paper that describes what the Lean tree proves
must match the declaration it names. Check especially:
1. Section 1.2's list of declarations against the actual files (does each name exist, and does it state
   what the paper says it states?).
2. Sections 9 and 10: the counts (modules, lines, declarations, build jobs, axioms), the claims about
   what is and is not formalised, and the statement that the moment lemmas take the tuple
   decomposition as a hypothesis.
3. Section 3.1's displayed moment formulas against the Lean statements of global_solid_third,
   global_plane_third and global_fourth (coefficients, signs, which quantity is which).
4. Every claim of the form "the kernel proves X" or "is checked".
5. Any statement in the paper that the formalisation cannot support (overclaim), and any place where
   the paper understates what is there.

Return a numbered list of findings. For each: severity (BLOCKER / MAJOR / MINOR), the exact quoted
sentence or formula, what is wrong, and the minimal correction. If you find nothing in a section, say
so in one line. Be adversarial; do not praise.
