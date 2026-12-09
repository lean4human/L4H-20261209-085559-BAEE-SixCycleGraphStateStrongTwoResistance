# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the six-cycle graph state strongly 2-resistant?

## Original statement

    Let $C_6$ be the cycle on vertices $0,\ldots,5$, with one qubit at each vertex. Its graph state $|C_6\rangle$ is obtained by applying a controlled-$Z$ gate along each cyclic edge to $|+\rangle^{\otimes 6}$. Its computational-basis amplitudes are
    
    $$
    \langle x\mid C_6\rangle=\frac{1}{8}(-1)^{\sum_{i=0}^{5}x_i x_{(i+1)\bmod 6}},
    \qquad x\in\{0,1\}^6 .
    $$
    
    Is this state strongly 2-resistant? In other words, do all three conditions hold?
    
    1. The initial projector $\rho=|C_6\rangle\langle C_6|$ is genuinely multipartite entangled.
    2. For every two-element set $J$ of vertices, the reduced state $\operatorname{Tr}_{J}\rho$ is genuinely multipartite entangled.
    3. For every three-element set $J$ of vertices, the reduced state $\operatorname{Tr}_{J}\rho$ is fully separable.

## Source or original work

    Zicheng Han, Wanchen Zhang and Xiande Zhang, A five-qubit 1-resistant graph state and stabilizer marginal certificates, arXiv:2606.08561v1, 7 June 2026. §VIII (Discussion), p. 8, first open question, the C₆ clause with m = 2. The graph-state construction and partial trace are in §II.A–B, p. 2.

## Definitions and assumptions

    Each qubit has Hilbert space $\mathbb C^2$. $\operatorname{Tr}_{J}$ traces out the qubits in $J$. A state is biseparable if it is a finite convex combination of tensor products of density operators across nontrivial bipartitions of its qubits. Each term can use its own bipartition. Genuine multipartite entanglement means that no such decomposition exists. Full separability means a finite convex combination of tensor products of single-qubit density operators. All density operators are positive semidefinite and have trace one.
