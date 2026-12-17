# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniform factorial asymptotic for labelled Latin rectangles at every height

## Original statement

    Erdős Problem 725 asks for an asymptotic formula for the number of $k\times n$ Latin rectangles. Let $L(k,n)$ be the number of labelled $k\times n$ Latin rectangles. For $n\ge 1$ and $0\le k\le n$, put
    
    $$
    \begin{aligned}
    \Phi(k,n)&=(n!)^k\left(\frac{n!}{(n-k)!}\right)^{2n}
      \frac{((n-k)n)!}{(n^2)!}\exp\!\left(-\frac{k}{2}+\frac{k}{3n}\right),\\
    F(k,n)&=\begin{cases}
      \Phi(k,n), & 0\le k<n,\\
      \Phi(n-1,n), & k=n.
    \end{cases}
    \end{aligned}
    $$
    
    Show that for every sequence of natural-number heights $k(n)\le n$, the ratio $L(k(n),n)/F(k(n),n)$ tends to $1$ as $n\to\infty$. Equivalently, the relative error tends to zero uniformly over all heights, including the square endpoint.

## Source or original work

    T. F. Bloom (catalog editor), Erdős Problem #725, question at the top of the entry, accessed 17 December 2026. The explicit answer is from Daniel Alex Mineev and Devin, Resolving Erdős Problem 725, December 2026, Theorem 1.1, Corollary 1.2 and Remark 1.3. Section 12 states the corresponding Lean proposition and points to the proof in the fixed source repository.

## Definitions and assumptions

    Rows, columns and symbols are labelled. Each row is a permutation of the $n$ symbols, and the entries in each column are distinct. Arrays differing in any entry are counted separately.
    
    At height $0$, the empty array is unique and $\Phi(0,n)=L(0,n)=1$. At height $1$, the count is $n!$ and $F(1,n)\sim n!$. At height $n-1$, every column is missing exactly one symbol. Each symbol is missing from exactly one column because it occurs exactly $n-1$ times in the rectangle. Appending the missing symbols in column order gives the unique last row. Deleting it gives the inverse map, so $L(n,n)=L(n-1,n)$, and the square branch uses $\Phi(n-1,n)$. The quotient $\Phi(n,n)/\Phi(n-1,n)$ tends to $e^{-1/2}$. The Lean functions are total on natural inputs, and the value at width $0$ has no effect on the limit as $n\to\infty$.
