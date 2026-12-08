# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    CayleyPy-4 Conjecture 16 on inverse-closed consecutive-cycle Schreier graphs

## Original statement

    Let \(k\in\{3,4,5\}\), \(N>k\), and \(0\le L\le N\). The vertices of the Schreier graph \(\mathrm{Gr}(L,N,k)\) of \(S_N/(S_L\times S_{N-L})\) are the words of length \(N\) with exactly \(L\) zeros and \(N-L\) ones. A move applies \((i,i+1,\ldots,i+k-1)\) or its inverse to the positions of a word, with \(0\le i\le N-k\). Thus it rotates a contiguous length-\(k\) block by one position in either direction. The distinguished central word is \(c=0^L1^{N-L}\).
    
    For a statistic \(D(k,L,N)\), consider the three assertions of Conjecture 16.
    
    1. For \(k=3\) and \(L\ge 2\) (the paper prints “\(L\ge 2\)(?)”),
       \[D(3,L,N)=\left\lceil\frac{L(N-L)}{2}\right\rceil.\]
    2. For \(k=4\) and \(L\ge 2\),
       \[D(4,L,N)=
       \begin{cases}
       (L/3)(N-L), & 3\mid L,\\
       \left\lfloor\frac{L(N-L)+2}{3}\right\rfloor, & 3\nmid L.
       \end{cases}\]
    3. For \(k=5\), “\(N,L,N-L\) large enough” means that there is a single cutoff \(C\) such that the equality holds for every pair with \(L\ge C\) and \(N-L\ge C\).
       \[D(5,L,N)=\left\lfloor\frac{LN+2}{4}\right\rfloor
       -2\left\lfloor\frac{L^2}{8}\right\rfloor
       -\mathbf 1_{L\equiv 2\pmod 4}\,\mathbf 1_{N\equiv 2\pmod 4}.\]
    
    Do all three assertions hold with \(D\) equal to the graph diameter \(\max_{x,y}d(x,y)\), or do all three hold with \(D\) equal to the eccentricity \(\max_y d(c,y)\) of the central word?

## Source or original work

    A. Chervov et al., CayleyPy-4: AI-Holography. Towards Analogs of Holographic String Dualities for AI Tasks, arXiv:2603.22195v1 (23 March 2026), §8.8, Conjecture 16, printed pp. 74–75, with §4.2.1 for the consecutive generators.

## Definitions and assumptions

    Use non-wrapping consecutive windows and include both rotations. For k = 3 and 4 require 2 ≤ L ≤ N and N > k. For k = 5 use a uniform eventual cutoff on both letter counts. No order between the two counts is imposed.
