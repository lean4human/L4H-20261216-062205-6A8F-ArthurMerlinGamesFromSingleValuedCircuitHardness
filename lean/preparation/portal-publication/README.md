# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Derandomizing Arthur Merlin games from single valued circuit lower bounds

## Original statement

    Suppose there are a language $L\in\mathrm{NE}\cap\mathrm{coNE}$ and a constant $\epsilon>0$ such that for every sufficiently large $n$, every single valued nondeterministic circuit computing $L$ at length $n$ has size at least $2^{\epsilon n}$. Then $\mathrm{AM}=\mathrm{NP}$.

## Source or original work

    Peter Bro Miltersen and N. V. Vinodchandran prove this implication by constructing hitting sets. Open Problem Garden cites their result in the discussion.

## Definitions and assumptions

    Use binary languages and uniform deterministic polynomial time predicates. In $\mathrm{AM}$ Arthur sends uniform random bits, then Merlin sends a witness. Acceptance means that some witness works for those coins. The acceptance probability is at least $2/3$ on members and at most $1/3$ on nonmembers. Both strings have polynomial length. A single valued nondeterministic circuit has a flag and a result bit. On every input some choice of extra bits must activate the flag and every such choice must give the correct answer. Size counts binary Boolean gates.
