# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Surjectivity of the three-, four-, and five-qubit brick wall circuits

## Original statement

    For each $n\in\{3,4,5\}$, let $F_n$ be the matrix-valued map obtained by evaluating the fixed $n$-qubit brick wall circuit specified below, with one independent real angle at each rotation gate. Is every one of the three maps surjective onto the corresponding special unitary group? More precisely, does
    $$
    \forall n\in\{3,4,5\}\quad\forall U\in\mathrm{SU}(2^n)\quad
    \exists\theta\in\mathbb{R}^{4^n-1}\quad F_n(\theta)=U
    $$
    hold, where $\mathrm{SU}(2^n)=\{U\in\mathbb{C}^{2^n\times 2^n}:U^\dagger U=I,\ \det U=1\}$? The equality is entry by entry in the computational basis.

## Source or original work

    David Wierichs, Korbinian Kottmann, and Nathan Killoran, Unitary synthesis with optimal brick wall circuits, preprint version one, November 20, 2025. Table One and its caption in Section Two on page 2.

## Definitions and assumptions

    Number the wires $1,\ldots,n$ from top to bottom. For the single-qubit Pauli matrices $Y$ and $Z$, put $R_P(t)=\cos(t/2)I-i\sin(t/2)P$ for $P\in\{Y,Z\}$. A gate on one wire acts by the identity on all other wires. The controlled-Z gate $\mathrm{CZ}_{a,b}$ is diagonal and multiplies a computational basis vector by $-1$ exactly when its bits on wires $a,b$ are both $1$.
    
    All gate orders below are chronological. The circuit first applies $R_Z,R_Y,R_Z$ on each wire. A full brick $B_{a,b}$ applies $\mathrm{CZ}_{a,b}$ and then $R_Y,R_Z$ on each of its two wires. Each occurrence of a rotation has its own angle. Evaluate the circuit on column vectors, so each successive gate multiplies the accumulated matrix on the left.
    
    - For $n=3$, repeat the layer $(B_{1,2},B_{2,3})$ six times. Then apply $B_{1,2}$, followed by $\mathrm{CZ}_{2,3}$ and one $R_Y$ on each of wires $2,3$. There are $63$ angles and $14$ controlled-Z gates.
    - For $n=4$, repeat the layer $(B_{1,2},B_{3,4},B_{2,3})$ twenty times. Then apply $\mathrm{CZ}_{1,2}$, followed by $R_Y,R_Z$ on wire $1$ and only $R_Y$ on wire $2$. There are $255$ angles and $61$ controlled-Z gates.
    - For $n=5$, repeat the layer $(B_{1,2},B_{3,4},B_{2,3},B_{4,5})$ sixty-three times. This completes the circuit with $1023$ angles and $252$ controlled-Z gates.
