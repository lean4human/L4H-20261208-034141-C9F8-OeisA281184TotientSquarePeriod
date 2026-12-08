# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s totient-square period conjecture for OEIS A281184

## Original statement

    Work in the ring of formal power series $\mathbb Q[[x]]$. Let $H$ and $C$ satisfy $H(0)=0$, $H'=C^3$, and $C=\cosh H$. Let $S$ satisfy $S(0)=0$ and $S'=(1+S^2)^2$. The source gives the exponential generating function
    $$
    \frac{d}{dx}\log(C+S)=C^3=\sum_{n\ge0}a(n)\frac{x^{2n}}{(2n)!}.
    $$
    Thus $a(n)=(2n)![x^{2n}]C^3$ for $n\ge0$, with $a(0)=1$ and $a(1)=3$.
    
    Peter Bala conjectured that, for every positive integer $k$, the integer sequence $a(n)$ reduced modulo $k$ is eventually periodic with period dividing $\varphi(k)^2$, where $\varphi$ denotes Euler’s totient function. Equivalently, for each $k\ge1$ there exists an integer $N\ge0$ such that
    $$
    a(n+\varphi(k)^2)\equiv a(n)\pmod{k}\qquad(n\ge N).
    $$
    Lien-Hung Su gives a written solution in Corollary 3.3 of his 2026 manuscript. The cited TrureTuring theorem supplies a Lean proof of this shift congruence and the existence of the source series and their integer sequence.

## Source or original work

    Peter Bala, the dated conjecture in the COMMENT (%C) of OEIS A281184, February 16, 2026. The EGF is specified in %N, %F and %e, with offset %O 0,2. The written solution is Lien-Hung Su (October 31, 2026), Corollary 3.3, p. 5, DOI 10.5281/zenodo.23835577. The Lean proof is in the cited fixed TrureTuring revision.

## Definitions and assumptions

    The defining primitive $H=\int C^3\,dx$ has constant term zero. Thus $C(0)=1$ and the formal logarithm of $C+S$ is defined by expanding at constant term $1$. The coefficient identity uses rational formal series and an integer-valued sequence. The modulus ranges over all positive integers, including $1$ and $2$.
