# The finite line at three for Kummer K3 surfaces

[English paper](K3-RamifiedLine.pdf) · [Typst source and checks](K3-RamifiedLine.zip)

This research preprint has undergone internal adversarial checks. It has not been externally peer-reviewed. It makes no claim of priority.

Over the rationals take E_d given by y² + y = d x³. Let X_d be the Kummer surface of the product of the quadratic twist of E_d by −3 with E_1. The coefficients A_d are the 3-primary part of the **geometric** Brauer group. Write C_n for a cyclic group of order n. The table concerns two subgroups of H¹(ℚ,A_d).

| d | Everywhere locally trivial subgroup J_d | Discrete Bloch–Kato group S_d |
|---|---|---|
| 2703 | C_3 ⊕ C_3 | J_d |
| 1590 | C_3 ⊕ C_3 | J_d ⊕ C_(3^b), with b finite and at least one |

Sections 2–8 give the global calculation and simultaneous prime choices. Sections 9–17 identify the residual finite line at three by a crystalline extension, a check of integral exactness, and two computations of a Laurent coefficient. The result selects the first family for every positive even m. Infinitely many rational forms in this family have S_d = J_d of order 3^m and exponent three. The surfaces become isomorphic over the algebraic closure.

The precise exponent b at 1590 remains open here. The calculation does not give the order of the arithmetic Brauer group or a general K3 leading-term formula.

## Inputs and verification

- [Split classes](https://github.com/huiminZheng-collab/K3-BSD/blob/f96da8d9b778d8d24820cdfabdd86ca1e89c788b/K3-SplitClasses.pdf) supplies the reciprocity and Frobenius computations used in §§2–8.
- [Kato, Theorem 14.2(1)](https://archive.numdam.org/item/AST_2004__295__117_0.pdf#page=120) supplies finiteness for the weight-three modular representation. See §§10–11 for references on Breuil–Kisin modules.

Extract the ZIP and run with Python 3.10 or later and assertions enabled. No third-party packages are required for the script.

    python paired_checks.py

The script verifies the two finite-field symbols, the grouped cyclotomic evaluations, the valuations in the good model, the corrected fifth-order coefficient for 2916 choices of truncated parameters, and the ramification arithmetic. These checks cover the indicated computations only.

Compile with Typst 0.15, Libertinus Serif and New Computer Modern Math.

    typst compile K3-RamifiedLine.typ
