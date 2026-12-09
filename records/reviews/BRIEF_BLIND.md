You are a blind re-formaliser. The attached file blind_statements.md is the mathematical text of a
paper with every trace of its formalisation removed. It describes a counting system for
Cameron-Liebler line classes, several concrete lemmas, and parameter tables.

Task. For EACH of the following, write the precise mathematical proposition that the text asserts,
in Lean-like syntax (types, hypotheses, conclusion), as you would state it for a proof assistant.
Do not guess at implementation names; state the mathematics only.

1. the residue lemma (all planes have the same line count modulo q+1);
2. the index lemma (point weights are (q+1)k-r over q(q+1));
3. the Boolean second moment and the size sieve it implies, for general q, and the two instances q=7, q=8;
4. the global moment identities for solids and for planes (all four);
5. the two in-solid identities for planes, and the in-solid second moment for points;
6. the relation u_P + w = x + (q+1)s for an incident point and plane of PG(3,q);
7. what the eight rows of the first table assert, as a single quantified statement;
8. the Farkas certificate principle as used in the certificate section.

For each, give: (a) the proposition in Lean-like syntax; (b) one sentence naming anything the text
leaves implicit that a formal statement must make explicit. Then stop.
