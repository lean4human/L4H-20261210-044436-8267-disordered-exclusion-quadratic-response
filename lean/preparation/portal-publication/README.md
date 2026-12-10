# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sakai–Akimoto quadratic-response conjecture for interacting exclusion rings

## Original statement

    Consider an exclusion process with $N$ particles on a ring of $L$ sites, where $2\le N\le L-2$ and site indices are taken modulo $L$. Each site holds at most one particle. At bias $\varepsilon$, a particle at $i$ jumps to $i+1$ at rate $p_i(\varepsilon)=(1+\varepsilon)w_{i,i+1}/2$ or to $i-1$ at rate $q_i(\varepsilon)=(1-\varepsilon)w_{i,i-1}/2$, provided the destination is vacant. Assume the positive base rates satisfy the equilibrium product condition and that both rate conditions (i) and (ii) below fail.
    
    Write $W_\varepsilon(S,T)$ for the total rate of allowed jumps taking occupied set $S$ to occupied set $T$. A stationary law $\pi_\varepsilon$ is a probability law supported on the $N$-particle configurations and satisfying
    $$
    \sum_S \pi_\varepsilon(S)W_\varepsilon(S,T)
    = \pi_\varepsilon(T)\sum_S W_\varepsilon(T,S)
    $$
    for each $T$. For any $\delta>0$ and any family $\pi_\varepsilon$ giving the unique stationary law for every $|\varepsilon|<\delta$, define the net stationary current across the bond from $0$ to $1$ by
    $$
    J(\varepsilon)=p_0(\varepsilon)\Pr_{\pi_\varepsilon}(0\in S,\ 1\notin S)
    -q_1(\varepsilon)\Pr_{\pi_\varepsilon}(1\in S,\ 0\notin S).
    $$
    The conjecture asserts that for every $c_1,c_2\in\mathbb R$ with
    $$
    J(\varepsilon)=c_1\varepsilon+c_2\varepsilon^2+o(\varepsilon^2)
    \qquad(\varepsilon\to 0),
    $$
    one has $c_2\ne 0$.

## Source or original work

    Issei Sakai and Takuma Akimoto, Symmetry breaking of current response in disordered exclusion processes, arXiv:2512.03316v2 (17 April 2026). Journal version: Phys. Rev. E 113, 044123 (2026), DOI 10.1103/21vm-n8gp. arXiv:2512.03316v2, §III.D, p. 3, final paragraph, the conjecture following conditions (i) and (ii).

## Definitions and assumptions

    There are at least two particles and at least two holes. The base rates $w_{i,i+1},w_{i,i-1}$ are positive at every site and satisfy
    $$
    \prod_i w_{i,i-1}=\prod_i w_{i,i+1}.
    $$
    Both of the following conditions fail.
    
    - (i) Bond-independent ratio. For every $-1<\varepsilon<1$, the ratio $p_i(\varepsilon)/q_{i+1}(\varepsilon)$ is independent of $i$.
    - (ii) Inversion correspondence. There exists a site $k$ such that for every site $i$, either $p_{k+i}(\varepsilon)=q_{k-i}(-\varepsilon)$ for all real $\varepsilon$, or $p_{k+i}(\varepsilon)=q_{k-i+1}(-\varepsilon)$ for all real $\varepsilon$. The choice of equality may depend on $i$.
