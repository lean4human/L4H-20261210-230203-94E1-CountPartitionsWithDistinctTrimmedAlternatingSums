# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting partitions with distinct trimmed alternating partial sums

## Original statement

    For a partition \(q=(q_1,\ldots,q_k)\) of \(n\), set \(s_0=0\) and \(s_j=q_j-s_{j-1}\) for \(1\le j\le k\). Let \(T(n)\) be the number of such partitions for which \(s_1,\ldots,s_k\) are pairwise distinct. Let \(d(m)\) be the number of partitions of \(m\) into distinct positive parts. Prove that
    \[
    T(n)=d(n+1)\qquad\text{for every }n\ge 0.
    \]

## Source or original work

    Gus Wiseman, OEIS A392698 (January 26, 2026), Comments, the conjecture on counting integer partitions. The displayed partitions support a shift by one in the index of A000009. The column of weight two contains two partitions, which is the value at index three.

## Definitions and assumptions

    The parts are positive integers in weakly decreasing order and satisfy \(q_1+\cdots+q_k=n\). Compute the recurrence in \(\mathbb{Z}\) and omit \(s_0\) from the distinctness test. At \(n=0\) the empty partition qualifies.
