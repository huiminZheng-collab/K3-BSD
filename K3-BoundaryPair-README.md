# Integral K3 boundaries and a split line

Two English research drafts, December 2026.

## An actual relation

[A split line and three finite classes on K3 double planes](K3-SplitLine.pdf) gives a double plane over the rationals with geometric Picard rank one and a primitive higher Chow boundary at three. The same symbol generates the entire local singular quotient at three for every coefficient prime. A separate finite-level calculation uses the obstruction to lifting a line modulo nine.

Theorem B varies the equation. Given a finite list of coefficient primes, it gives a Zariski dense set in the indicated parameter space with three independent real regulator classes finite at all finite places. They split off an integral rank-three summand at the listed primes. Theorem B does not assert that the fixed example in Theorem A satisfies this rank test. The local arguments use [Model Comparison](K3-ModelComparison.pdf), in particular its integral comparison and, for the finite-level refinement, the unramified twist-one assertion. The deformation and arithmetic arguments develop [Double Plane](K3-DoublePlane.pdf) and [Two Nodes](K3-TwoNodes.pdf).

## The quotient for all fibers

[A common boundary group for K3 residue tests](K3-CommonBoundary.pdf) compares supports, including the fiber at the coefficient prime, and gives conditional tests for Selmer finiteness from distributions of actual boundaries. Its quantitative hypotheses include the separate monodromy and distribution inputs in [Auxiliary](K3-Auxiliary.pdf), [Divisor Tests](K3-CommonBoundary.pdf) and [Brauer Weights](K3-SplitLine.pdf). We have not verified all of these hypotheses for the split-line family.

A single fiber does not give the distribution on a fixed surface needed by these tests. These notes do not prove the general Tamagawa number conjecture, Selmer finiteness for general K3 surfaces, or a leading-term formula. No priority claim is made.

## Reproducing the checks

K3-BoundaryPair.zip includes the two PDFs, standalone Typst 0.15 sources, the check programs, expected logs, this README and SHA256SUMS. Run in the extracted directory with assertions enabled.

- Python 3.10 or later, standard library. Run `python check_common_boundary.py` for finite illustrations. Run `python check_split_line.py` to verify the polynomial identities, integer minors, ranks and the reciprocal polynomials using the included point-count log.
- Python with SymPy. Run `python check_split_center.py` for the real center, signs, four Hessians and the off-axis ideal.
- To regenerate the point-count log in a fresh PowerShell 7 session with .NET, use the following commands. The enumeration goes up to degree eleven in both characteristics and can take several minutes. The Python check reads the file beside its source.

```powershell
Add-Type -Path ./split_counts.cs -CompilerOptions '/optimize+'
[IndepSSCounts]::Run().Trim() | Set-Content -LiteralPath split_counts.log -Encoding utf8
```

The checks concern explicit arithmetic and finite examples. The comparison theorems, deformation arguments and global Selmer claims require mathematical review.
