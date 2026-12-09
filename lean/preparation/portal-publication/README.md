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

## Source attribution

Authors: Jaehak Lee, Kyunghyun Baek, Jiyong Park, Jaewan Kim, Hyunchul Nha

Location: arXiv:2104.12307v2, §IV.B, printed and PDF p. 7, Conjecture 1, Eq. (29), immediately after Eq. (28). Figure 3 and the numerical discussion continue on p. 8.

Lee, Baek, Park, Kim and Nha introduce the channel output measure in Eq. (28) and conjecture Eq. (29) with numerical evidence in Fig. 3. TrureTuring contributors refute the universal equality by exhibiting a qubit Pauli channel for which every single-channel output has maximal coherence at most 3/4 and an entangled Bell input to two copies has output maximal coherence at least 225/272. The fixed declaration is D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation.result at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.

Previous manuscript commit: `094d33f1e99a31802aa306407a6b8a9b11e79e21`

## 中文题面

对固定标准正交基下的密度矩阵 $\rho$，定义其最大相干度为
$$\eta(\rho)=\sup\left(\{0\}\cup\left\{\frac{|\rho_{ij}|}{\sqrt{\rho_{ii}\rho_{jj}}}:i\ne j,\ \rho_{ii}\rho_{jj}>0\right\}\right).$$
这里密度矩阵是迹为一的复半正定矩阵。对角元乘积为零的下标对贡献零。对有限维量子信道 $\Phi$，定义其输出最大相干度为
$$\widetilde\eta(\Phi)=\sup_{\rho}\eta(\Phi(\rho)),$$
上确界遍及信道输入空间上的全部密度矩阵。这里将式 (28) 的最大化表述为取上确界。

对于任意两个有限维量子信道 $\Phi_1,\Phi_2$，猜想 1 中的输出最大相干度张量化等式是否成立？
$$\widetilde\eta(\Phi_1\otimes\Phi_2)=\max\{\widetilde\eta(\Phi_1),\widetilde\eta(\Phi_2)\}.$$
联合信道的优化范围包括其输入空间张量积上的全部密度矩阵，特别包括纠缠输入态。

## 中文假设

每个信道都是完全正且保迹的映射。等价地，它由有限个复 Kraus 矩阵 $K_r$ 表示，满足 $\sum_r K_r^\dagger K_r=I$，并由 $\Phi(\rho)=\sum_r K_r\rho K_r^\dagger$ 给出。两个信道可以具有不同的输入及输出维数。若它们的 Kraus 矩阵族分别为 $(K_r)_r$ 和 $(L_s)_s$，则联合信道在乘积基下的 Kraus 矩阵族为 $(K_r\otimes L_s)_{r,s}$。
