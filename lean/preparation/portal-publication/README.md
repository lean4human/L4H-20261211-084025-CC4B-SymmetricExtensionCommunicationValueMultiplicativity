# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Multiplicativity of the symmetric extension relaxation of communication value

## Original statement

    Let $k\ge 1$ be an integer, and let $A_1,B_1,A_2,B_2$ be nonzero finite-dimensional complex Hilbert spaces. For every $R\in\mathrm{Sym}_k(A_1:B_1)$ and $Q\in\mathrm{Sym}_k(A_2:B_2)$, does
    $$
    \operatorname{cv}_{\mathrm{Sym}_k}(R\otimes Q)
    =
    \operatorname{cv}_{\mathrm{Sym}_k}(R)\operatorname{cv}_{\mathrm{Sym}_k}(Q)
    $$
    hold? On the left, group the systems as $(A_1\otimes A_2):(B_1\otimes B_2)$ and use the same extension level $k$. Theorem Eight proves the case $k=1$.

## Source or original work

    Eric Chitambar, Ian George, Brian Doolittle, and Marius Junge, The Communication Value of a Quantum Channel, IEEE Transactions on Information Theory, volume 69, pages 1660–1679, 2023. Section Seven, subsection A, pages fourteen and fifteen of the first arXiv version, from the remarks on the symmetric extendable cone through equation one hundred five.

## Definitions and assumptions

    For a bipartite system $A:B$, write $B^{(1)},\ldots,B^{(k)}$ for the copies of $B$, with $B^{(1)}$ identified with $B$. An operator $X$ on $A\otimes B$ belongs to $\mathrm{Sym}_k(A:B)$ if it has a positive semidefinite extension $E$ on $A\otimes B^{\otimes k}$ satisfying
    $$
    \begin{aligned}
    (I_A\otimes W_\pi)E(I_A\otimes W_\pi)^* &= E
       &&\text{for every }\pi\in S_k,\\
    \operatorname{Tr}_{B^{(2)}\cdots B^{(k)}}E &= X,\\
    E^{\Gamma_{B^{(1)}}} &\succeq 0.
    \end{aligned}
    $$
    Here $W_\pi$ permutes the copies of $B$, $\Gamma_{B^{(1)}}$ is partial transpose on the first copy in a fixed orthonormal basis, and the trace over the empty list of copies is the identity map. For an objective operator $X$ on $A\otimes B$, the relaxed value is
    $$
    \operatorname{cv}_{\mathrm{Sym}_k}(X)
    =
    \max\left\{\operatorname{Tr}(X\Omega)\ \middle|\ 
    \Omega\in\mathrm{Sym}_k(A:B),\ 
    \operatorname{Tr}_A\Omega=I_B
    \right\}.
    $$
