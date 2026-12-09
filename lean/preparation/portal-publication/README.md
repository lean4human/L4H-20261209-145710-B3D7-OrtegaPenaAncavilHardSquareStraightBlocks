# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ortega–Peña-Ancavil Question 5.2 on the Yang–Baxter obstruction for straight hard-square blocks

## Original statement

    Does the nonexistence conclusion of Corollary 4.2 extend to straight horizontal blocks of every length \(k\ge 3\)?
    
    Let \(S_k\) be the binary words of length \(k\) with no consecutive ones. Write a blocked face \([a,b;c,d]\) with top row \(a,b\) and bottom row \(c,d\), where \(a,b,c,d\in S_k\). It is admissible if the last bit of each left block and the first bit of the block to its right are never both one, and corresponding bits in each column of blocks are never both one. Write \(F_k\) for this set of faces and \(n(s)\) for the number of ones in a word \(s\).
    
    For arbitrary \(A,B,C,D\in\mathbb C^\times\), define the blocked hard-square weight by
    \[
    Q_0[a,b;c,d]=A^{n(a)}B^{n(b)}C^{n(c)}D^{n(d)}
    \quad\text{on }F_k,
    \]
    extended by zero outside \(F_k\). Must it be impossible, on every connected open domain \(\Omega\subseteq\mathbb C\), for a single analytic Yang–Baxter family on the common support \(F_k\) to have \(W_{p_0,r_0}=Q_0\) for some \(p_0,r_0\in\Omega\)?

## Source or original work

    Gabriel Ortega and Eliecer Peña-Ancavil, A Local Yang–Baxter Obstruction for the Hard-Square Model, arXiv:2611.06780v1 (4 November 2026), DOI 10.48550/arXiv.2611.06780. §5, Question 5.2, final sentence, printed p. 21. This is the straight horizontal extension of §4.1, Corollary 4.2, printed p. 19.

## Definitions and assumptions

    Every \(W_{u,v}\), with \(u,v\in\Omega\), vanishes outside \(F_k\). For each face its weight is holomorphic in \(u\) with \(v\) fixed and in \(v\) with \(u\) fixed. For every \(p,q,r\in\Omega\), use \((P,Q,R)=(W_{p,q},W_{p,r},W_{q,r})\). There must be one scalar \(\rho(p,q,r)\in\mathbb C^\times\) such that Eq. (2.2) holds for all ordered boundary heights \(a,b,c,d,e,f\in S_k\).
    \[
    \sum_{g\in S_k}P[f,g;a,b]\,Q[e,d;f,g]\,R[d,c;g,b]
    =\rho\sum_{g\in S_k}R[e,g;f,a]\,Q[g,c;a,b]\,P[e,d;g,c].
    \]
