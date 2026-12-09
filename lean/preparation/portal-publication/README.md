# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Baek–Park–Kim–Nha Conjecture 1 on tensorization of output maximal coherence

## Original statement

    For a density matrix $\rho$ in a fixed orthonormal basis, define its maximal coherence by
    $$\eta(\rho)=\sup\left(\{0\}\cup\left\{\frac{|\rho_{ij}|}{\sqrt{\rho_{ii}\rho_{jj}}}:i\ne j,\ \rho_{ii}\rho_{jj}>0\right\}\right).$$
    Here a density matrix is a complex positive semidefinite matrix of trace one. Pairs with vanishing diagonal product contribute zero. For a finite-dimensional quantum channel $\Phi$, define its output maximal coherence by
    $$\widetilde\eta(\Phi)=\sup_{\rho}\eta(\Phi(\rho)),$$
    where the supremum is over every density matrix on the input space. This uses the supremum convention for the maximization in Eq. (28).
    
    For any two finite-dimensional quantum channels $\Phi_1,\Phi_2$, is the output maximal coherence tensorization identity of Conjecture 1 true?
    $$\widetilde\eta(\Phi_1\otimes\Phi_2)=\max\{\widetilde\eta(\Phi_1),\widetilde\eta(\Phi_2)\}.$$
    The optimization for the joint channel includes all density matrices on the tensor product of its input spaces, in particular entangled inputs.

## Source or original work

    Jaehak Lee, Kyunghyun Baek, Jiyong Park, Jaewan Kim and Hyunchul Nha. Fundamental limits on concentrating and preserving tensorized quantum resources. Physical Review Research 4, 043070 (2022). DOI 10.1103/PhysRevResearch.4.043070. arXiv:2104.12307v2 (2 January 2024). §IV.B, printed and PDF p. 7, Conjecture 1, Eq. (29), immediately after Eq. (28). Figure 3 and the numerical discussion continue on p. 8.

## Definitions and assumptions

    Each channel is completely positive and trace preserving. Equivalently, it is represented by a finite family of complex Kraus matrices $K_r$ with $\sum_r K_r^\dagger K_r=I$ and $\Phi(\rho)=\sum_r K_r\rho K_r^\dagger$. The two channels may have distinct input and output dimensions. If their Kraus families are $(K_r)_r$ and $(L_s)_s$, the joint channel has Kraus family $(K_r\otimes L_s)_{r,s}$, using the product bases.
