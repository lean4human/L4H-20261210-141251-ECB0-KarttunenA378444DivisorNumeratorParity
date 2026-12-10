# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karttunen’s OEIS A378444 conjecture on divisors with even reduced numerator

## Original statement

    For every positive integer $n$, does the identity $\mathrm{A378444}(n)=\left\lceil\mathrm{A174273}(n)/2\right\rceil$ hold?

## Source or original work

    Antti Karttunen, OEIS A378444, the fourth FORMULA item dated May 14, 2025. See the sequence heading and OFFSET for the divisor count and its range, and OEIS A174273 and A035263 for the right-hand sequence.

## Definitions and assumptions

    For a positive integer $d=\prod_p p^{e_p}$, put $r(d)=\sum_{p:\,e_p>0} e_p/p$. The sum for $d=1$ is zero. Let $\mathrm{A083345}(d)$ be the numerator of $r(d)$ in lowest terms with positive denominator. Then $\mathrm{A378444}(n)$ counts the positive divisors $d$ of $n$ for which $\mathrm{A083345}(d)$ is even. The sequence $\mathrm{A174273}$ is the inverse Möbius transform of $\mathrm{A035263}$, so $\mathrm{A174273}(n)=\sum_{d\mid n}\mathrm{A035263}(d)$ over positive divisors. Here $\mathrm{A035263}(d)$ equals $1$ when the exponent of $2$ in $d$ is even and $0$ otherwise. The exponent is $0$ for odd $d$. The ceiling is taken after rational division by $2$.
