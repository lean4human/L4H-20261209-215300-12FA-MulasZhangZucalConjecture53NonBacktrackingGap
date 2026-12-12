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

## Source attribution

Authors: Raffaella Mulas, Dong Zhang, Giulio Zucal

Location: arXiv:2303.00373v2, §5, Conjecture 5.3, p. 16. The definition of the gap and the minimum-degree hypothesis are on p. 14.

The authors prove the bounds in Theorem 5.1 and Corollary 5.2 and cite Jost, Mulas, and Torres [17] for the regular case and certain graphs containing a cycle to which [17, Theorem 5.6] applies. They pose the general minimum-degree bound as Conjecture 5.3.

作者证明了定理 5.1 和推论 5.2 的界，并引用 Jost、Mulas 与 Torres 的文献 [17] 说明正则图和含有满足该文定理 5.6 的圈的图已知成立。猜想 5.3 提出了一般的最小度上界。

Previous manuscript commit: `f5174ae206a18ab279318cad0e4b76bd616c3114`

## 中文题面

用 $G$ 的有向边给非回溯转移矩阵 $T$ 编号，每条边的两个方向都纳入。对 $a=(u,v)$ 和 $b=(x,y)$，令
$$
T_{a,b}=\begin{cases}
1/(\deg_G(v)-1) & \text{若 }v=x\text{ 且 }y\ne u,\\
0 & \text{其他情形}.
\end{cases}
$$
非回溯拉普拉斯矩阵为 $L=I-T$。它到 $1$ 的谱隙为
$$
\varepsilon(G)=\min_{\lambda\in\sigma_{\mathbb C}(L)}|1-\lambda|
=\min_{\mu\in\sigma_{\mathbb C}(T)}|\mu|.
$$
每个满足假设的图是否都有
$$
\varepsilon(G)\le \frac{1}{\delta-1}\,?
$$

## Mathematical value

The conjecture bounds the distance from one to the complex spectrum of the non-backtracking Laplacian using only the minimum degree of the original graph. The paper reports equality for regular graphs.

## 中文价值说明

该猜想仅用原图的最小度控制一到非回溯拉普拉斯矩阵复谱的距离。论文指出，正则图可取等号。
