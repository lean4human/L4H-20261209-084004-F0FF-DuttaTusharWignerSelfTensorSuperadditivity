# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dutta–Tushar Conjecture 5.7 on self-tensor superadditivity of the Wigner distance

## Original statement

    Use the fixed Wootters product frame. For \(a=(q,p)\in\mathbb F_2^2\), its one-qubit phase-point operator is
    \[
     A_a=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr),
    \]
    where \(X,Y,Z\) are the Pauli matrices. For \(n=1,2\), use \(A_\alpha=A_{a_1}\otimes\cdots\otimes A_{a_n}\) at \(\alpha=(a_1,\ldots,a_n)\) and write \(W_\omega(\alpha)=2^{-n}\operatorname{Tr}(\omega A_\alpha)\). Write \(\operatorname{Stab}_n\) for the set of pure \(n\)-qubit Pauli stabilizer states. Form the free Wigner polytope and the Wigner distance by
    \[
     \mathcal W_{\mathrm{free}}^{(n)}
       =\operatorname{conv}\{W_\tau:\tau\in\operatorname{Stab}_n\},
     \qquad
     C(\omega)=\min_{f\in\mathcal W_{\mathrm{free}}^{(n)}}\|W_\omega-f\|_1.
    \]
    For every single-qubit density matrix \(\rho\) with Bloch coordinates satisfying \(r_xr_yr_z\le 0\), does
    \[
     C(\rho\otimes\rho)\ge 2C(\rho)
    \]
    hold?

## Source or original work

    Soumyojyoti Dutta and Tushar, A Phase-Space Geometric Measure of Magic in Qubit Systems, arXiv:2603.20792v3 (2026). p. 8, §5.4, Conjecture 5.7 (Self-tensor superadditivity, s ≤ 0 branch). “For any qubit state ρ with s(ρ) ≤ 0” The frame and distance are defined on p. 3, §§2.1, 2.3 and 3.1–3.2, Eqs. (3)–(4) and Definition 3.1. The sign convention is on p. 7, §5.2, Observation 5.1.

## Definitions and assumptions

    A single-qubit density matrix is a complex \(2\times 2\) positive semidefinite matrix with trace one. The Bloch coordinates are \(r_j=\operatorname{Tr}(\rho P_j)\) for \(P_x=X,\ P_y=Y,\ P_z=Z\). The branch condition includes zero coordinates and applies to pure and mixed states. A pure Pauli stabilizer state is the projector onto the one-dimensional common \(+1\) eigenspace of an abelian subgroup of order \(2^n\) in the \(n\)-qubit Pauli group, whose elements are tensor products of \(I,X,Y,Z\) times a phase in \(\{1,-1,i,-i\}\). The free polytope for two qubits includes entangled stabilizer states. The \(\ell^1\) norm is the sum of absolute values over all phase points.

## Source attribution

Authors: Soumyojyoti Dutta, Tushar

Location: p. 8, §5.4, Conjecture 5.7 (Self-tensor superadditivity, s ≤ 0 branch). “For any qubit state ρ with s(ρ) ≤ 0”

Dutta and Tushar introduced the Wigner distance in Definition 3.1 and established the general product upper bound in Theorem 4.6. Following Conjecture 5.7, they derived the conjectured inequality conditional on equality in the nonpositive branch of Observation 5.1(i).

Previous manuscript commit: `378ab37f2bacf32bbe369d491aa8021293775256`

## 中文题面

固定 Wootters 乘积相空间框架。对 \(a=(q,p)\in\mathbb F_2^2\)，单量子比特相点算子为
\[
 A_a=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr),
\]
其中 \(X,Y,Z\) 为 Pauli 矩阵。对 \(n=1,2\)，在相点 \(\alpha=(a_1,\ldots,a_n)\) 处取 \(A_\alpha=A_{a_1}\otimes\cdots\otimes A_{a_n}\)，并记 \(W_\omega(\alpha)=2^{-n}\operatorname{Tr}(\omega A_\alpha)\)。以 \(\operatorname{Stab}_n\) 表示全部 \(n\) 量子比特 Pauli 纯稳定子态。自由 Wigner 多胞体和 Wigner 距离定义为
\[
 \mathcal W_{\mathrm{free}}^{(n)}
   =\operatorname{conv}\{W_\tau:\tau\in\operatorname{Stab}_n\},
 \qquad
 C(\omega)=\min_{f\in\mathcal W_{\mathrm{free}}^{(n)}}\|W_\omega-f\|_1.
\]
对每个 Bloch 坐标满足 \(r_xr_yr_z\le 0\) 的单量子比特密度矩阵 \(\rho\)，是否有
\[
 C(\rho\otimes\rho)\ge 2C(\rho)
\] ？
