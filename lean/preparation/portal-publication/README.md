# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rana–Parashar–Lewenstein Conjecture 7 on ℓ₁ Coherence and Relative Entropy of Coherence

## Original statement

    In a fixed orthonormal basis for a finite-dimensional complex Hilbert space, write $\Delta(\rho)=\operatorname{diag}(\rho_{11},\ldots,\rho_{nn})$ for the diagonal part of a density matrix $\rho$. Define the base-two von Neumann entropy by $S_2(\rho)=-\sum_{k=1}^n\lambda_k\log_2\lambda_k$, where $\lambda_1,\ldots,\lambda_n$ are the eigenvalues of $\rho$ counted with multiplicity. The two coherence measures are $C_{\ell_1}(\rho)=\sum_{i\ne j}|\rho_{ij}|$ and $C_r(\rho)=S_2(\Delta(\rho))-S_2(\rho)$.
    
    Conjecture 7 asserts that every such state satisfies
    $$
    C_{\ell_1}(\rho)\ge C_r(\rho).
    $$

## Source or original work

    Swapan Rana, Preeti Parashar and Maciej Lewenstein, Trace-distance measure of coherence, arXiv:1511.01854v2 (21 January 2016). Physical Review A 93, 012110 (2016). DOI 10.1103/PhysRevA.93.012110. arXiv:1511.01854v2, §III.B (Arbitrary states), p. 5, Conjecture 7. The definitions are in §II, Eq. (3b), p. 2, and §III, Eq. (13) and the paragraph following it, p. 4.

## Definitions and assumptions

    The dimension $n$ is any positive integer. The matrix $\rho$ is complex, positive semidefinite and has trace one. Rank-deficient states are included, with $0\log_2 0=0$. The sum for $C_{\ell_1}$ runs over all ordered pairs of distinct basis indices.
