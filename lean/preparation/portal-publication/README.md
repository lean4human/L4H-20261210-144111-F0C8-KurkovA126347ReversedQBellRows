# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s conjecture on reversed q-Bell row polynomials (OEIS A126347)

## Original statement

    Define the q-Bell polynomials $B_n(x)\in\mathbb{Z}[x]$ by $B_0(x)=1$ and, for every integer $n\ge 1$,
    $$
    B_n(x)=\sum_{k=0}^{n-1}\binom{n-1}{k}B_k(x)x^k.
    $$
    In the same polynomial ring, let $R(0,0)=1$ and, for $n\ge 1$ and $0\le k\le n$, define
    $$
    R(n,k)=R(n-1,n-1)+x^n\sum_{j=0}^{k-1}R(n-1,j).
    $$
    For each $n\ge 0$, write $B_{n+1}(x)=\sum_{j=0}^{d_n}b_{n+1,j}x^j$ with $d_n=\binom{n+1}{2}$. Kurkov conjectured that, for every $n\ge 0$,
    $$
    R(n,n)=\sum_{j=0}^{d_n}b_{n+1,j}x^{d_n-j}.
    $$

## Source or original work

    Mikhail Kurkov, conjecture in the FORMULA field of OEIS A126347, 6 July 2025. The entry is credited to Paul D. Hanna.

## Definitions and assumptions

    Rows are indexed from zero. The indeterminate $x$ corresponds to $q$ in the OEIS definition of $B_n$. For $n\ge 1$, the sum in $R(n,0)$ is empty and equals zero, so the recurrence uses only entries of the previous row.
