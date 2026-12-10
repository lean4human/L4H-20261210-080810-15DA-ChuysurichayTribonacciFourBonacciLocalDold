# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Local Dold good primes for the Tribonacci and four-Bonacci sequences

## Original statement

    Is the set of local Dold good primes empty for each of the Tribonacci sequence $T=(1,1,2,4,\ldots)$ and the four-Bonacci sequence $B=(1,1,1,2,5,\ldots)$? Equivalently, is $G_D(T)=G_D(B)=\varnothing$?

## Source or original work

    Sompong Chuysurichay, Sawian Jaidee, Chatchawan Panraksa, and Thomas Ward, The local Dold congruence for Fibonacci and Lucas sequences, arXiv:2609.24544v1 (21 September 2026). §4, “Remarks and open problems”, p. 11 (PDF p. 11), second paragraph, the computational observation beginning “starting with the intriguing observation”. The Dold congruence and good primes are defined in §1, pp. 1–2, with good primes in Definition 1.2.

## Definitions and assumptions

    Both sequences start at index $1$. Set $T_1=T_2=1$ and $T_3=2$, and set $B_1=B_2=B_3=1$ and $B_4=2$. For every $n\ge 1$, their next terms are
    
    $$
    T_{n+3}=T_{n+2}+T_{n+1}+T_n,\qquad
    B_{n+4}=B_{n+3}+B_{n+2}+B_{n+1}+B_n.
    $$
    
    For a prime $p$ and a positive integer $m$, let $v_p(m)$ be the largest $e\ge 0$ with $p^e\mid m$. For $a=T$ or $B$, let $G_D(a)$ consist of the primes $p$ for which every integer $n\ge 1$ satisfies
    
    $$
    n\mid\sum_{d\mid n}\mu(n/d)\,p^{v_p(a_d)}.
    $$
    
    The sum uses the positive divisors $d$ of $n$, $\mu$ is the Möbius function, and divisibility is in $\mathbb{Z}$.
