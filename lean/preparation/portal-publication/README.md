# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ahmed–Kunjwal Conjecture V.1 on genuinely multipartite maximal-clique partitions of mixed-alphabet Hamming graphs

## Original statement

    For every integer $n\ge 4$ and every tuple of integers $d_1,\ldots,d_n$ with $d_i\ge 2$ for all $i$, the mixed-alphabet Hamming graph $H(n,[d_1,\ldots,d_n])$ admits a genuinely multipartite partition into maximal cliques.
    
    Its vertices are the words in $\prod_{i=1}^n\{0,\ldots,d_i-1\}$, with an edge between two words exactly when they differ in one coordinate. A partition into maximal cliques is a family of nonempty inclusion-maximal cliques in which each vertex belongs to exactly one member. A full line in direction $i$ fixes all coordinates except $i$ and lets coordinate $i$ range over its entire alphabet. The partition is genuinely multipartite if it contains a full line in every coordinate direction.

## Source or original work

    Nasra Daher Ahmed and Ravi Kunjwal, Characterizing unitaries via quasi-process functions, arXiv:2610.00579v1 (2026). DOI 10.48550/arXiv.2610.00579. §V.B (Maximum depth), Conjecture V.1 and the preceding alphabet-size condition, p. 8. See Definition V.1 and the discussion before §V.A, p. 7.

## Definitions and assumptions

    The number of factors is $n\ge 4$. Each size $d_i\ge 2$ is independently chosen, and equal sizes are allowed. In Lean, `Fin n` indexes the coordinates and `Fin (d i)` labels their alphabets. Every maximal clique is a full coordinate line under these hypotheses.
