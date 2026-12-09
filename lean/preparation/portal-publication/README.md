# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dhamapurkar–Deng Conjecture 1 on the quantum walk cross-integral bound for two cycles

## Original statement

    Does the following bound hold for every pair of cycle orders and displacements as above and every real $T\ge 0$?
    
    $$\left|\int_0^T F_{n_1,l_1}(t)F_{n_2,l_2}(t)\,dt\right|\le 32n_1\bigl(n_2\log n_2\bigr)^2+32n_2\bigl(n_1\log n_1\bigr)^2.$$

## Source or original work

    Shyam Dhamapurkar and Xiu-Hao Deng, “Quantum walk mixing is faster than classical on periodic lattices,” arXiv:2309.16352v1 (2023). Physica A 630, 129252 (2023), DOI 10.1016/j.physa.2023.129252. Conjecture 1, case d = 2, Eq. (15), printed and PDF p. 4, right column. Appendix B, Eq. (B8), printed and PDF p. 9. The root of unity is defined on p. 8.

## Definitions and assumptions

    Let $n_1>n_2$ be odd positive integers with $\gcd(n_1,n_2)=1$. For $i\in\{1,2\}$, let $l_i\in\{0,\dots,n_i-1\}$ represent the displacement from $0$ on the cycle $\mathbb{Z}/n_i\mathbb{Z}$. For a positive integer $n$, an integer displacement $l$, and real time $t$, put $w_n=\exp(2\pi i/n)$ and define the sum from Eq. (B8).
    
    $$F_{n,l}(t)=\sum_{\substack{0\le j,k<n\\ j\ne k,\ j+k\ne n}}\exp\!\left(-it\sin\!\frac{\pi(j+k)}{n}\sin\!\frac{\pi(j-k)}{n}\right) w_n^{\,l(j-k)}.$$
    
    Here $\log$ denotes the natural logarithm.
