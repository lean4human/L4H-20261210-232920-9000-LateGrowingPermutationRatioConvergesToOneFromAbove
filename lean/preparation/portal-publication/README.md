# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shah–Kiselev Conjecture 3.1 on the late-growing permutation ratio

## Original statement

    For each positive integer $p$, let $N=2p$ and let $S_N$ be the group of permutations of $\{1,\ldots,N\}$. For $\sigma\in S_N$ and $1\le k\le N-1$, define
    $$
    T_k(\sigma)=\sum_{i=N-k+1}^{N}(\sigma(i)-1-p).
    $$
    Let $\Phi_p$ consist of the permutations $\sigma\in S_N$ with $\sigma(1)=1$ and $T_k(\sigma)\ge 0$ for every $1\le k\le N-1$. Prove that
    $$
    \lim_{p\to\infty}\frac{|\Phi_p|}{(2p-2)!}=1
    \qquad\text{and}\qquad
    \frac{|\Phi_p|}{(2p-2)!}>1 \quad\text{for every integer }p\ge 2.
    $$
    For $p=1$ the ratio equals $1$.

## Source or original work

    Kian C. Shah and Arthemy V. Kiselev, New integer sequence OEIS A392 714 counts Wronskians: fast evaluation via late-growing permutations, arXiv:2610.08636v1 (2026). Section 3, Definition 3.1 and equation (6), p. 6, and Conjecture 3.1, p. 7.

## Definitions and assumptions

    The parameter $p$ ranges over positive integers. The suffix sums are taken in $\mathbb{Z}$, and the factorial normalization and limit are evaluated in $\mathbb{R}$.
