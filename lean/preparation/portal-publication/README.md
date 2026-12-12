# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Van Berkel and Bosma’s conjectured exact periods for a greedy three-sumfree family

## Original statement

    For a natural number $d\ge 3$, let $S=S_{1,d-1,2d-1}$ be the increasing sequence with these three seeds. Each subsequent term is the least integer greater than the preceding term that cannot be written as the sum of three distinct earlier terms.
    
    Index the terms as $s_0,s_1,\ldots$ and let $D_i=s_{i+1}-s_i$. A positive integer $P$ is a period of the first differences from index $K$ if $D_{i+P}=D_i$ for every $i\ge K$. Let $k$ be the least such onset and $p$ the least such positive period. Let $m$ be the least positive shift for which there exists a cutoff $N$ with $n\in S\iff n+m\in S$ for every $n\ge N$.
    
    The quantitative clause of Conjecture Four asserts that for every $d\ge 3$ with $d\notin\{3,5\}$, all three least parameters exist and satisfy
    \[
    (k,p,m)=(d+3,d,8d-1).
    \]
    With these parameters the periodic tail satisfies $s_{i+p}=s_i+m$ for every $i\ge k$.

## Source or original work

    Daan van Berkel and Wieb Bosma, On t-sumfree sequences, arXiv:2609.16843v2 (2026), DOI 10.48550/arXiv.2609.16843. The second clause of Conjecture Four in Section One on page 3. Pages 1 and 2 define the greedy rule, characteristic sequence, first differences, and minimal periods.

## Definitions and assumptions

    The conjectured equality ranges over natural numbers $d\ge 3$ with $d\ne 3$ and $d\ne 5$. The first-difference indices start at zero. The characteristic shift is measured on integer values.
