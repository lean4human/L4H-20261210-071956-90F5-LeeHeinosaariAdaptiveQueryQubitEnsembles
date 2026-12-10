# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Heinosaari’s adaptive-query advantage question for ensembles of four or more qubit states

## Original statement

    For every $n\ge4$ and every ensemble $(q,\rho)$ as above, does
    $$
    P_{\mathrm{post}}^{\mathrm{adap}}(q,\rho)\le P_{\mathrm{pre}}(q,\rho)
    $$
    hold? Equivalently, for every finite adaptive post-measurement strategy $(M,(X_{z,\ell}),f)$, must its success probability satisfy
    $$
    V_{\mathrm{adap}}(q,\rho;M,f)\le P_{\mathrm{pre}}(q,\rho)?
    $$
    The quantifier allows general prior distributions and mixed or pure qubit states. The question in the paper about the existence of an advantage for an ensemble of four qubit states is included as the $n=4$ case.

## Source or original work

    Hanwool Lee and Teiko Heinosaari, arXiv:2608.01167v1, Discussion, p. 6 (the $n\ge4$ suggestion), with definitions in Eqs. (2), (3), (5), (12) and (13).

## Definitions and assumptions

    Let $n\ge4$ be an integer and $X=\{1,\ldots,n\}$. An ensemble of qubit states consists of priors $q_x\ge0$ with $\sum_{x\in X}q_x=1$ and density matrices $\rho_x\in M_2(\mathbb C)$ satisfying $\rho_x\succeq0$ and $\operatorname{tr}(\rho_x)=1$.
    
    For a binary query choose a partition $X=X_0\sqcup X_1$. In the pre-measurement scenario one is told the cell $X_\ell$ of the true symbol before choosing the measurement. For each cell choose effects $A_{\ell,x}\succeq0$ for $x\in X_\ell$, with $\sum_{x\in X_\ell}A_{\ell,x}=I_2$ whenever the cell is nonempty. An empty cell contributes zero. Define the optimal success probability
    $$
    P_{\mathrm{pre}}(q,\rho)=\sup_{X_0,X_1,A}\sum_{\ell=0}^1\sum_{x\in X_\ell}q_x\operatorname{Re}\operatorname{tr}(\rho_x A_{\ell,x}).
    $$
    
    In an adaptive post-measurement strategy, first perform an arbitrary finite POVM $(M_z)_{z=1}^m$ with $M_z\succeq0$ and $\sum_z M_z=I_2$. For each outcome $z$ choose a binary partition $X=X_{z,0}\sqcup X_{z,1}$ and a guess $f(z,\ell)\in X_{z,\ell}$ for each reply $\ell\in\{0,1\}$. Its success probability is
    $$
    V_{\mathrm{adap}}(q,\rho;M,f)=\sum_{z=1}^m\sum_{\ell=0}^1q_{f(z,\ell)}\operatorname{Re}\operatorname{tr}\bigl(\rho_{f(z,\ell)}M_z\bigr).
    $$
    Write $P_{\mathrm{post}}^{\mathrm{adap}}$ for the optimum over these strategies. The traces of products of positive semidefinite matrices are real, so the real parts agree with the probabilities in the paper.
