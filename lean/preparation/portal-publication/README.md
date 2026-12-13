# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniform comparison of Schatten approximation numbers with Gelfand and Kolmogorov numbers

## Original statement

    For every pair of exponents $0<p,q\le\infty$, do there exist positive constants $L_{p,q}$ and $U_{p,q}$ depending only on $p$ and $q$ such that the following holds for every positive integer $N$ and every integer $1\le n\le N^2$?
    
    $$
    \begin{aligned}
    m_n(I_{p,q}^N)&=\max\{c_n(I_{p,q}^N),d_n(I_{p,q}^N)\},\\
    L_{p,q}\,m_n(I_{p,q}^N)&\le a_n(I_{p,q}^N)\le U_{p,q}\,m_n(I_{p,q}^N).
    \end{aligned}
    $$

## Source or original work

    Joscha Prochno and Michał Strzelecki, Approximation, Gelfand, and Kolmogorov numbers of Schatten class embeddings, March 2021 preprint. Page ten, opening paragraph of the third subsection of Section One, Missing cases and conjectures.

## Definitions and assumptions

    Let $M_N(\mathbb R)$ be the space of real $N\times N$ matrices. For $0<r\le\infty$, let $S_r^N$ be this space with the Schatten norm or quasi-norm given by the singular values $\sigma_j(A)$.
    
    $$
    \|A\|_{S_r}=
    \begin{cases}
    \left(\sum_{j=1}^{N}\sigma_j(A)^r\right)^{1/r}, & 0<r<\infty,\\
    \max_{1\le j\le N}\sigma_j(A), & r=\infty .
    \end{cases}
    $$
    
    Let $I_{p,q}^N:S_p^N\to S_q^N$ be the identity on matrices. Here $R$ ranges over real linear maps from $M_N(\mathbb R)$ to itself, $F$ ranges over real linear subspaces of the domain, and $E$ ranges over real linear subspaces of the codomain.
    
    $$
    \begin{aligned}
    a_n(I_{p,q}^N)&=\inf_{\operatorname{rank}R<n}\ \sup_{\|A\|_{S_p}\le1}\|A-R(A)\|_{S_q},\\
    c_n(I_{p,q}^N)&=\inf_{\operatorname{codim}F<n}\ \sup_{\substack{A\in F\\\|A\|_{S_p}\le1}}\|A\|_{S_q},\\
    d_n(I_{p,q}^N)&=\inf_{\operatorname{dim}E<n}\ \sup_{\|A\|_{S_p}\le1}\ \inf_{B\in E}\|A-B\|_{S_q}.
    \end{aligned}
    $$
    
    The conjecture paragraph prints a non-strict lower endpoint at zero. The exponent range here follows the definitions of the Schatten classes on pages three and fourteen.
