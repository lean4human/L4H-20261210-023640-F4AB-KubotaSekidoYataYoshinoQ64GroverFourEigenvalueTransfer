# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kubota–Sekido–Yata–Yoshino Question 6.4 on perfect Grover state transfer with four distinct adjacency eigenvalues

## Original statement

    For a finite, simple, connected $k$-regular graph $G=(V,E)$, let $A$ be its adjacency matrix and $\mathcal A=\{(x,y),(y,x):\{x,y\}\in E\}$ its set of symmetric arcs. For an arc $a$, let $o(a)$ and $t(a)$ be its origin and terminus and $a^{-1}$ its reversal. Define the boundary matrix $d$ and the reversal matrix $R$ by
    $$
    d_{x,a}=\frac{\delta_{x,t(a)}}{\sqrt{\deg_G(t(a))}},
    \qquad R_{a,b}=\delta_{a,b^{-1}},
    $$
    where $\delta$ is the Kronecker delta. The Grover evolution matrix is $U=R(2d^*d-I)$, where $d^*$ is the conjugate transpose. If $e_x$ is the coordinate unit vector at $x$, then $d^*e_x$ is the vertex-type state at $x$.
    
    Does there exist such a graph whose set of distinct adjacency eigenvalues is exactly
    $$
    \sigma(A)=\{k,k/2,0,-k/2\}
    $$
    and for which there are distinct vertices $x,y\in V$, an integer $\tau\ge 1$, and $\gamma\in\mathbb C$ with $|\gamma|=1$ satisfying
    $$
    U^\tau d^*e_x=\gamma d^*e_y?
    $$
    If no such graph exists, prove its nonexistence.

## Source or original work

    Sho Kubota, Hiroto Sekido, Harunobu Yata and Kiyoto Yoshino, Strongly regular and strongly walk-regular graphs that admit perfect state transfer, arXiv:2506.02530v2 (3 February 2026). §6, Question 6.4, p. 19, and the preceding paragraph. See §2.1, p. 3, for the Grover matrix and §2.2, p. 4, Definition 2.3 for vertex-type perfect state transfer and the distinct-eigenvalue set.

## Definitions and assumptions

    The degree $k$ ranges over positive integers. Graphs are undirected, finite, simple, connected and $k$-regular. The four displayed eigenvalues must all occur, with no others. Their multiplicities are unrestricted. The evolution is the discrete-time Grover walk on the symmetric arcs, and transfer is between distinct vertex-type states at a positive integer time, up to a unit complex phase.
