# Derandomizing Arthur Merlin games from single valued circuit lower bounds

## Original statement

Suppose there are a language $L\in\mathrm{NE}\cap\mathrm{coNE}$ and a constant $\epsilon>0$ such that for every sufficiently large $n$, every single valued nondeterministic circuit computing $L$ at length $n$ has size at least $2^{\epsilon n}$. Then $\mathrm{AM}=\mathrm{NP}$.

## Source or original work

Peter Bro Miltersen and N. V. Vinodchandran prove this implication by constructing hitting sets. Open Problem Garden cites their result in the discussion.

## Definitions and assumptions

Use binary languages and uniform deterministic polynomial time predicates. In $\mathrm{AM}$ Arthur sends uniform random bits, then Merlin sends a witness. Acceptance means that some witness works for those coins. The acceptance probability is at least $2/3$ on members and at most $1/3$ on nonmembers. Both strings have polynomial length. A single valued nondeterministic circuit has a flag and a result bit. On every input some choice of extra bits must activate the flag and every such choice must give the correct answer. Size counts binary Boolean gates.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Unconditional derandomization of Arthur-Merlin games

https://web.archive.org/web/20250218182013id_/http://www.openproblemgarden.org/op/unconditional_derandomization_of_mathcal_am

File SHA-256: 8c32a2bcadc7387317419a362c3f10e3f7a05d9753430d7f0b330eb808839d2c

Open Problem Garden, node 454, Discussion, the result cited as MV99

It is also known that under hardness assumptions $ \mathcal{AM}= \mathcal{NP} $ (See [MV99]).
