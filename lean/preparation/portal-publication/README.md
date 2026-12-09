# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mulas–Zhang–Zucal Conjecture 5.3 on the non-backtracking Laplacian gap

## Original statement

    Index the non-backtracking transition matrix $T$ by the oriented edges of $G$, taking both orientations of each edge. For $a=(u,v)$ and $b=(x,y)$, set
    $$
    T_{a,b}=\begin{cases}
    1/(\deg_G(v)-1) & \text{if }v=x\text{ and }y\ne u,\\
    0 & \text{otherwise}.
    \end{cases}
    $$
    The non-backtracking Laplacian is $L=I-T$. Its spectral gap from $1$ is
    $$
    \varepsilon(G)=\min_{\lambda\in\sigma_{\mathbb C}(L)}|1-\lambda|
    =\min_{\mu\in\sigma_{\mathbb C}(T)}|\mu|.
    $$
    Does every graph satisfying the assumptions obey
    $$
    \varepsilon(G)\le \frac{1}{\delta-1}\,?
    $$

## Source or original work

    Raffaella Mulas, Dong Zhang, and Giulio Zucal, “There is no going back: Properties of the non-backtracking Laplacian,” arXiv:2303.00373v2 (29 May 2023). DOI 10.1016/j.laa.2023.10.014. §5, Conjecture 5.3, p. 16. The definition of the gap and the minimum-degree hypothesis are on p. 14. The transition probabilities appear in Definition 1.1 and Remark 1.7, pp. 2–3.

## Definitions and assumptions

    Let $G$ be a finite nonempty simple graph on $n$ vertices with minimum degree $\delta\ge 2$. Assume $G$ is not isomorphic to the cycle graph $C_n$.
