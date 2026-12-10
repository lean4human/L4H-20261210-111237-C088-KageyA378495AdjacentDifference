# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s OEIS A378495 conjecture on the adjacent difference of derangement counts

## Original statement

    For natural numbers $n$ and $k$ with $2\le k\le n$, let $T(n,k)$ be the number of derangements in $S_n$ with no cycle of length $k$. A derangement is a permutation with no fixed points.
    
    For each $m\in\mathbb N$, the zero-indexed sequence A238474 is given by
    $$
    b(m)=\frac{(-1)^m(m+3)!}{2(m+1)}.
    $$
    Does every natural number $n\ge 4$ satisfy
    $$
    T(n,n-1)-T(n,n-2)=\lvert b(n-4)\rvert?
    $$

## Source or original work

    Peter Kagey, The On-Line Encyclopedia of Integer Sequences, A378495 (2024), kagey2024a378495. A378495, archived revision 70, FORMULA (%F), first conjecture, with the literal shift n−4 and range n ≥ 4. The entry heading defines the triangle and FORMULA gives T(n,1) = 0.

## Definitions and assumptions

    The conjecture ranges over all natural numbers $n\ge 4$. The difference of the counts and the division in $b(m)$ are taken in $\mathbb Q$. The OEIS convention $T(n,1)=0$ is outside the two columns used here.
