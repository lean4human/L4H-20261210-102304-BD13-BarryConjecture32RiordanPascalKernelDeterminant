# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry’s Conjecture 32 on the Riordan–Pascal Kernel Determinant

## Original statement

    Let $T_{j,k}$ be the integer entry in row $j$ and column $k$ of the Riordan array $M^{(2)}(1,1)$. In terms of formal power series,
    $$
    g(x)=\frac{1}{1-x},\qquad f(x)=\frac{x(1+x)}{(1-x)^2},\qquad
    T_{j,k}=[x^j]\bigl(g(x)f(x)^k\bigr).
    $$
    Write $P_j(x)=\sum_{k=0}^j T_{j,k}x^k$. For each integer $n\ge 0$, let $M_n=(T_{i,k})_{0\le i,k\le n}$ be the leading $(n+1)\times(n+1)$ block. Define the matrix $\widetilde D_n$ of the same size by
    $$
    (\widetilde D_n)_{i,k}
    =[x^i y^k]\sum_{j=0}^{n} P_j(x)P_j(y)
    \qquad (0\le i,k\le n).
    $$
    Show that for every integer $n\ge 0$,
    $$
    \widetilde D_n=M_n^{\mathsf T}M_n
    \qquad\text{and}\qquad
    \det(\widetilde D_n)=1.
    $$

## Source or original work

    Paul Barry, “A Note on a Family of Generalized Pascal Matrices Defined by Riordan Arrays,” Journal of Integer Sequences 16 (2013), Article 13.5.4. §6, Conjecture 32, printed and PDF p. 20. The last paragraph of p. 19 specifies m = 2 and a = b = 1 and gives the sum with index j.

## Definitions and assumptions

    All indices start at zero. The parameters are fixed at $m=2$ and $a=b=1$ as in the lead-in on p. 19. The variables $x$ and $y$ are independent formal variables and all coefficients are integers.
