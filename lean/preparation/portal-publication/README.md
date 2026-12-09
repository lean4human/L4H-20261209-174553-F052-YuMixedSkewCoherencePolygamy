# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yu’s mixed-state skew-information coherence polygamy conjecture

## Original statement

    For a density matrix $X$ in an orthonormal reference basis $E$, let
    $$C_E(X)=1-\sum_{e\in E}\langle e,\sqrt X\, e\rangle^2,\qquad
    Q_E(X)=1-C_E(X),$$
    where $\sqrt X$ is the positive semidefinite square root. Fix local reference bases $E_A,E_B$ for $\mathbb C^m,\mathbb C^n$ and use their product basis for the joint state. Given a joint density matrix $\rho_{AB}$, set $\rho_A=\operatorname{Tr}_B\rho_{AB}$ and $\rho_B=\operatorname{Tr}_A\rho_{AB}$.
    
    For all $m,n\in\mathbb N$ with $mn\ge 6$ and every density matrix $\rho_{AB}$ on $\mathbb C^m\otimes\mathbb C^n$, does
    $$Q_{E_A\otimes E_B}(\rho_{AB})\le Q_{E_A}(\rho_A)\,Q_{E_B}(\rho_B)$$
    hold? Yu’s Theorem 2 establishes this inequality for pure states. The conjecture asks whether it extends to arbitrary mixed states at the stated total dimension.

## Source or original work

    Chang-shui Yu. Quantum Coherence via Skew Information and Its Polygamy. Phys. Rev. A 95, 042337 (2017), DOI 10.1103/PhysRevA.95.042337. Locations refer to arXiv:1704.04871v1. PDF p. 9, §VIII (Discussion and Conclusions), first paragraph, beginning the conjecture “However, we would like to conjecture that it could hold”. PDF p. 12, Appendix D (The conjecture), repeats the same conjecture in its final sentence. The inequality is Theorem 2, Eq. (29), p. 5, with the coherence in Lemma 1, Eq. (2), p. 2. The conjecture is about total dimension, as illustrated by Figs. 1–4 on pp. 11–12.

## Definitions and assumptions

    Density matrices are complex positive semidefinite matrices of trace one. The dimension bound is on the product $mn$. The marginals use the local reference bases inherited from the joint product basis.
