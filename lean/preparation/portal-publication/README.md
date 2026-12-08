# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Oboudi’s Conjecture 1 on comparability of equal-order trees

## Original statement

    For every positive integer $n$, let $T_1$ and $T_2$ be arbitrary finite simple trees with $n$ vertices each. Does at least one of the following weak comparisons always hold?
    $$T_1\succeq T_2\quad\text{or}\quad T_2\succeq T_1.$$
    The comparison $\succeq$ is the independence-polynomial order defined below.

## Source or original work

    Mohammad Reza Oboudi, On the largest real root of independence polynomials of graphs, an ordering on graphs, and starlike trees, arXiv:1303.3222v1 (2013), DOI 10.48550/arXiv.1303.3222. §3, Conjecture 1, printed p. 4 (PDF p. 4), including the preceding total-order guess.

## Definitions and assumptions

    For a nonempty finite simple graph $G$, write $I(G,x)=\sum_{r=0}^{|V(G)|}s_r(G)x^r$, where $s_r(G)$ counts independent vertex sets of size $r$, including the empty set for $r=0$. Let $\xi(G)$ be the greatest real root of $I(G,x)$. Such a root exists for nonempty finite simple graphs. Following §3 of Oboudi’s preprint, define the weak comparison by
    $$G\succeq H\quad\Longleftrightarrow\quad I(G,x)\le I(H,x)\quad\text{for all }x\in[\xi(G),0].$$
    The interval includes both endpoints and its left endpoint is determined by the first graph. Trees are connected and acyclic. Both may have the same independence polynomial, in which case both comparisons hold.
