# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mahalingam–Pandoh Conjecture 5.6 on the maximum number of scattered palindromes

## Original statement

    For a finite word $w$, let $SP(w)$ be the number of distinct nonempty palindromic subsequences and let $q=|\operatorname{Alph}(w)|$ count the different letters appearing in $w$. A subsequence is obtained by deleting positions and keeping the remaining letters in order. It is palindromic when it equals its reversal.
    
    Mahalingam and Pandoh conjecture that the maximum of $SP(w)$ over all words of length $n$ is
    $$
    M(n)=\begin{cases}
    3\cdot 2^{\lceil n/2\rceil-1}-2, & n\text{ odd},\\
    2^{n/2+1}-2, & n\text{ even}.
    \end{cases}
    $$
    
    For each $n\ge 1$, every word of length $n$ satisfies $SP(w)\le M(n)$. Equality forces $q=\lceil n/2\rceil$ for odd $n$, and $q\in\{n/2,n/2+1\}$ for even $n$. Each listed value of $q$ is attained by some word of length $n$ with $SP(w)=M(n)$.

## Source or original work

    Kalpana Mahalingam and Palak Pandoh, Counting scattered palindromes in a finite word, arXiv:2108.02729v1, 5 August 2021. §5, Conjecture 5.6, p. 18. See §2, pp. 2–3, for the definitions.

## Definitions and assumptions

    The maximum ranges over all finite words of the prescribed length, with the number of different letters allowed to vary. The Lean target uses alphabets with decidable equality and gives the attaining words over $\mathbb{N}$. The upper bound also includes $n=0$, where $SP(w)=M(0)=0$. Attainment at each listed alphabet size and the equality condition are stated for $n\ge 1$.
