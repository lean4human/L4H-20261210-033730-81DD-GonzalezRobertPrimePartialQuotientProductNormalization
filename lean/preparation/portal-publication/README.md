# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Normalizing adjacent prime partial-quotient products (González Robert et al., Problem 1)

## Original statement

    Does there exist a deterministic function $\sigma\colon\mathbb{N}\to\mathbb{R}_{>0}$ and positive finite real numbers $d,\kappa$ such that, as $n\to\infty$, the sequence $S'_{n,2}/\sigma(n)$ converges in measure to $d$, and $(S'_{n,2}(x)-M'_{n,2}(x))/\sigma(n)$ converges to $\kappa$ for Lebesgue-almost every $x$?

## Source or original work

    Gerardo González Robert, Mumtaz Hussain, Benjamin Ward, and Lauren White, Continued Fractions with Large Prime Partial Quotients, arXiv:2507.17167v1 (23 July 2025). §7.1, p. 21, Problem 1 and the definitions of S′ and M′ immediately above Theorem 7.4.

## Definitions and assumptions

    For each irrational $x\in(0,1)$ let $a_j(x)$ be its $j$th regular continued-fraction partial quotient, starting at $j=1$. Set $a'_j(x)=a_j(x)$ when $a_j(x)$ is prime, and $a'_j(x)=0$ otherwise. For every $n\ge 1$, put
    
    $$
    S'_{n,2}(x)=\sum_{j=1}^{n}a'_j(x)a'_{j+1}(x),
    \qquad
    M'_{n,2}(x)=\max_{1\le j\le n}a'_j(x).
    $$
    
    The sum uses $a'_{n+1}(x)$. Both modes of convergence use Lebesgue measure on $(0,1)\setminus\mathbb{Q}$.
