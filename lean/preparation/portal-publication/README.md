# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mansour’s Problem 1 on Catalan enumeration of level sequences avoiding 101 and 102

## Original statement

    For each integer $n\ge 1$, let $a_n$ be the number of length-$n$ level sequences avoiding both patterns 101 and 102. Prove the ordinary generating function identity posed in Problem 1.
    $$F_{\{101,102\}}(x)=\sum_{n\ge 1}a_n x^n=\frac{1-\sqrt{1-4x}}{2x}-1.$$
    Interpret the square root as the formal power series with constant term $1$. Equivalently, prove that for every $n\ge 1$, the count is the $n$th Catalan number.
    $$a_n=C_n=\frac{1}{n+1}\binom{2n}{n}.$$

## Source or original work

    Toufik Mansour, Wilf Classes for Level Sequences Avoiding Patterns of Length Three, Mathematics 14(11), article 1983, published 4 June 2026. DOI 10.3390/math14111983. Section 4, Problem 1, p. 11.

## Definitions and assumptions

    For a finite sequence $u=(u_1,\ldots,u_m)$ of nonnegative integers, define its number of levels by
    $$\operatorname{lev}(u)=\bigl|\{j:1\le j<m,\ u_j=u_{j+1}\}\bigr|.$$
    For $n\ge 1$, a level sequence of length $n$ is a sequence $w=(w_1,\ldots,w_n)$ of nonnegative integers satisfying $w_1=0$ and
    $$w_i\le 1+\operatorname{lev}(w_1,\ldots,w_{i-1})\qquad (2\le i\le n).$$
    Pattern occurrences are subsequences. It avoids 101 if there are no indices $1\le i<j<k\le n$ with $w_j<w_i=w_k$, and avoids 102 if there are no such indices with $w_j<w_i<w_k$.
