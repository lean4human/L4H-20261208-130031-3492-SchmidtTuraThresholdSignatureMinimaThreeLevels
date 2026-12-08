# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schmidt–Tura Problem 8.2 on minimal threshold graph signatures at three levels

## Original statement

    Let $x=(t_1,s_1,t_2,s_2,t_3,s_3)\in\mathbb{Z}_{>0}^6$. Let $G_x$ be the connected threshold graph with creation sequence $0^{t_1}1^{s_1}0^{t_2}1^{s_2}0^{t_3}1^{s_3}$. A $0$ introduces a vertex with no edges to earlier vertices, and a $1$ introduces a vertex joined to every earlier vertex. Write $D(G_x)$ for the real shortest-path distance matrix and $i_+(D(G_x))$ for the number of its strictly positive eigenvalues, counted with multiplicity. The order $r\le x$ compares the six coordinates entrywise.
    
    Prove that the 47 signatures in $M$ below are exactly the coordinatewise minimal signatures with $i_+(D(G_x))\ge 2$. Equivalently, for every positive signature $x$, prove that the qualifying locus is the upward closure of $M$.
    
    $$i_+(D(G_x))\ge 2 \quad\Longleftrightarrow\quad \exists r\in M,\ r\le x.$$
    
    $$
    \begin{array}{ll}
    (1,1,1,1,1,4) & (1,1,1,1,2,3) \\
    (1,1,1,5,1,3) & (1,1,1,7,1,1) \\
    (1,1,2,1,1,3) & (1,1,2,2,1,2) \\
    (1,1,2,2,3,1) & (1,1,2,3,1,1) \\
    (1,1,3,1,1,2) & (1,1,3,1,13,1) \\
    (1,1,3,2,1,1) & (1,1,4,1,4,1) \\
    (1,1,5,1,2,1) & (1,1,7,1,1,1) \\
    (1,2,1,3,1,3) & (1,2,1,5,1,1) \\
    (1,2,2,2,2,1) & (1,2,3,1,9,1) \\
    (1,2,4,1,3,1) & (1,3,1,2,1,3) \\
    (1,3,1,4,1,2) & (1,3,1,4,2,1) \\
    (1,3,2,2,1,1) & (1,3,3,1,7,1) \\
    (1,4,1,4,1,1) & (1,5,1,1,1,3) \\
    (1,5,1,3,1,2) & (1,5,1,3,9,1) \\
    (1,5,3,1,6,1) & (1,6,1,3,5,1) \\
    (1,7,1,3,3,1) & (1,9,1,3,2,1) \\
    (1,9,3,1,5,1) & (1,13,1,3,1,1) \\
    (2,1,1,1,1,3) & (2,1,1,3,1,1) \\
    (2,1,2,2,1,1) & (2,1,3,1,5,1) \\
    (2,1,4,1,3,1) & (3,1,1,1,1,2) \\
    (3,1,1,1,5,1) & (3,1,1,2,1,1) \\
    (3,1,2,1,3,1) & (3,1,3,1,2,1) \\
    (3,1,5,1,1,1) & (3,2,1,1,1,1) \\
    (4,1,1,1,1,1)
    \end{array}
    $$

## Source or original work

    Dionatan R. Schmidt and Fernando C. Tura, The inertia of the distance matrix of threshold graphs, arXiv:2612.02794v1 (1 December 2026), DOI 10.48550/arXiv.2612.02794. §8, p. 19, Problem 8.2, restricted to three levels. The signature is defined in Eq. (1.1), pp. 1–2.

## Definitions and assumptions

    Let $x=(t_1,s_1,t_2,s_2,t_3,s_3)\in\mathbb{Z}_{>0}^6$. Let $G_x$ be the connected threshold graph with creation sequence $0^{t_1}1^{s_1}0^{t_2}1^{s_2}0^{t_3}1^{s_3}$. A $0$ introduces a vertex with no edges to earlier vertices, and a $1$ introduces a vertex joined to every earlier vertex. Write $D(G_x)$ for the real shortest-path distance matrix and $i_+(D(G_x))$ for the number of its strictly positive eigenvalues, counted with multiplicity. The order $r\le x$ compares the six coordinates entrywise.
