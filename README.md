# Contribute to the LeanQEC Zoo

This is the public submission repository for the [LeanQEC Zoo](https://verifiedqc.github.io/leanqec-prove2me/). It uses a pinned revision of the public [Lean-QEC library](https://github.com/VerifiedQC/Lean-QEC). You can work on a mission and submit a pull request without access to the private catalogue repository.

## Get started

1. [Fork this repository](https://github.com/VerifiedQC/leanqec-contributions/fork) and clone your fork. Install Lean with [elan](https://github.com/leanprover/elan#installation). The `lean-toolchain` file selects the version.
2. From your clone, download only the Mathlib cache needed by the starter and build it. Open the folder in VS Code with the Lean extension if you want the live goal view.

   ```sh
   lake exe cache get Mathlib.Data.ZMod.Basic Mathlib.InformationTheory.Hamming Mathlib.LinearAlgebra.Matrix.ToLin Mathlib.Data.Matrix.ColumnRowPartitioned Mathlib.LinearAlgebra.Matrix.Kronecker Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
   lake build LeanQECContrib
   ```
3. Pick one [starter lemma](#starter-lemmas) or a [larger mission](#pick-a-mission). Create a branch and add one file such as `submissions/Iceberg.lean` with `import LeanQECContrib` at the top. Use letters, digits, and underscores in module names and a distinct name or namespace for your theorem. Run the same check as CI:

   ```sh
   bash scripts/check-submissions.sh
   ```

4. Push your branch to your fork and [open a pull request](https://github.com/VerifiedQC/leanqec-contributions/compare) against this repository's `main`. On GitHub, use **compare across forks** to select your branch. Include the mission link, the result you proved, the construction reference, and the exact check command you ran.

Use the existing definitions of code and distance. Do not add `sorry`, `admit`, `native_decide`, or new axioms. Add `#print axioms` for the main theorem(s) in your submission. Keep the starter statements unchanged and include any new helper lemmas in your own file.

### Automatic PR checks

The **Build and audit proofs** check runs on PRs to `main`, and a PR can be merged only after it passes. It builds the starter kit and every Lean file under `submissions/`, treats submission warnings as errors, and rechecks the compiled proofs in Lean’s kernel. The axiom audit allows only `propext`, `Classical.choice`, and `Quot.sound`, so a proof depending on `sorry`, `admit`, `native_decide`, or a custom axiom fails even through a helper.

Look under **Checks** on your PR for the build error or the declaration and its forbidden axioms. GitHub may require a maintainer to approve a first-time contributor’s workflow run; this does not require repository access. A green check does not replace review of the theorem statement or the code construction.

## Starter lemmas

Each goal in [`LeanQECContrib.lean`](LeanQECContrib.lean) is a proposition to prove, not an admitted theorem. For a first PR, add one theorem whose type is the named proposition (for example `LeanQECContrib.IcebergWeightOneGoal`). The starter lemmas need only the Mathlib imports above, not a Lean-QEC build.

### Iceberg orthogonality

`LeanQECContrib.IcebergOrthogonalityGoal`: show that the two all-ones checks commute at every allowed block length. Hint: their dot product is the sum of `2 * m` ones in `ZMod 2`.

### Iceberg weight-one detection

`LeanQECContrib.IcebergWeightOneGoal`: show that the syndrome of a weight-one vector is nonzero. Hint: isolate the only nonzero coordinate in the sum.

### Iceberg weight-two logical witness

`LeanQECContrib.IcebergWeightTwoGoal`: exhibit a weight-two vector with zero syndrome that is not a multiple of the all-ones row. Hint: use the first two coordinates; the length is at least four.

### Constant repetition block

`LeanQECContrib.ParityBlockConstantGoal`: prove that zero checks on adjacent pairs force every bit to equal the first bit. Hint: show adjacent bits are equal in `ZMod 2`, then use `Fin.induction`.

### Hamming two-column syndrome

`LeanQECContrib.HammingTwoColumnSyndromeGoal`: show that the sum of two distinct binary columns is nonzero. Hint: if the sum were zero, compare the two vectors coordinate by coordinate in `ZMod 2`.

### Hamming three-column witness

`LeanQECContrib.HammingThreeColumnWitnessGoal`: find three nonzero, pairwise distinct columns that sum to zero. Hint: use two coordinate unit vectors and their sum. This constructs a zero-syndrome vector; the full distance proof must still show it is not a stabilizer.

### Hypergraph product orthogonality

`LeanQECContrib.HypergraphProductOrthogonalityGoal`: show that the X checks `hgpX A B` and the Z checks `hgpZ A B` of the hypergraph product of any two binary matrices are orthogonal. Hint: use `Matrix.fromCols_mul_fromRows` and `Matrix.mul_kronecker_mul`; both cross terms equal `A ⊗ₖ B`, and `x + x = 0` in `ZMod 2`.

### Planar transpose kernel

`LeanQECContrib.PlanarTransposeKernelGoal`: show that the transposed open repetition check has trivial kernel. In the hypergraph-product count of logical qubits, this term vanishes for the planar code. Hint: coordinate 0 of the product is `w 0`, and each later coordinate adds one new entry; induct along the chain.

### Toric crossing loops

`LeanQECContrib.ToricCrossingLoopsGoal`: find a loop of `L` qubits with zero X syndrome and a loop of `L` qubits with zero Z syndrome that share exactly one qubit, which bounds the toric distance by `L`. Hint: take a column and a row of the first qubit block; every row and column of the cyclic check has two ones.

### Rotated single-qubit detection

`LeanQECContrib.RotatedSingleQubitDetectionGoal`: show that every qubit of the `d × d` grid lies in an X check and in a Z check of the rotated surface code. Hint: among the four plaquettes touching a qubit, pick one away from the excluded edge, then shift its row or column by one to fix the parity.

### Rotated orthogonality

`LeanQECContrib.RotatedOrthogonalityGoal`: show that the X and Z checks of the rotated surface code are orthogonal for every `d`. Hint: each entry of the product is a row count times a column count; an X and a Z plaquette are never diagonal neighbors, so one count is 0 or 2.

### Rotated crossing logicals

`LeanQECContrib.RotatedCrossingLogicalsGoal`: find a weight-`d` vector with zero X syndrome and a weight-`d` vector with zero Z syndrome that share one qubit, which bounds the distance by `d`. Hint: take the top row and the left column; each X check meets the top row in zero or two qubits.

### Closed-walk vertex parity

`LeanQECContrib.ClosedWalkVertexParityGoal`: show that a closed walk with no repeated consecutive vertex has an even number of steps at each vertex. In a surface code, a face check and a vertex check therefore overlap in an even number of edges. Hint: split the steps into those leaving `w` and those entering `w`; these sets are disjoint, and `i ↦ i + 1` maps the second onto the first.

### Two-ones column dependency

`LeanQECContrib.TwoOnesColumnDependencyGoal`: show that the rows of a binary matrix with exactly two ones in each column sum to zero. Every edge has two endpoints and lies on two faces, so this gives one dependency among the vertex checks and one among the face checks. Hint: each column sum is `1 + 1` in `ZMod 2`.

### Connected edge parity

`LeanQECContrib.ConnectedEdgeParityGoal`: show that on a connected graph, a `ZMod 2` vertex labeling with zero sum across every edge is constant. So the vertex checks have rank `V − 1`, and the face checks rank `F − 1` on the dual graph. Hint: adjacent labels are equal; induct on a walk from `u` to `v`.

### Tessellation count

`LeanQECContrib.TessellationCountGoal`: count the ones of a binary matrix by rows and by columns to show `s * m = 2 * n` when each row has `s` ones and each column two. For an `{r, s}` tessellation with `n` edges, this gives `s V = 2 n` and `r F = 2 n`. Hint: write both cards as sums of indicators and swap the sums.

## Pick a mission

| Mission | Where to start |
| --- | --- |
| [Iceberg code family](https://verifiedqc.github.io/leanqec-prove2me/missions.html#iceberg-family) | Build on the [Iceberg starter lemmas](#iceberg-orthogonality) and prove the ranks and exact distance. |
| [Rectangular quantum parity](https://verifiedqc.github.io/leanqec-prove2me/missions.html#rectangular-quantum-parity) | Use the [repetition-block lemma](#constant-repetition-block) in the construction. Show that the two checks encode one logical qubit with exact distance `min a b` for `a, b ≥ 2`. |
| [Quantum Hamming family](https://verifiedqc.github.io/leanqec-prove2me/missions.html#quantum-hamming-family) | Build on the [column lemmas](#hamming-two-column-syndrome) to prove CSS orthogonality, the ranks, and the exact distance `3`. |
| [Planar and toric codes as hypergraph products](https://verifiedqc.github.io/leanqec-prove2me/missions.html#planar-toric-products) | Start from the [hypergraph product lemmas](#hypergraph-product-orthogonality). Prove `[[d² + (d − 1)², 1, d]]` for `planarX`/`planarZ` and `[[2L², 2, L]]` for `toricX`/`toricZ`, for every `d, L ≥ 2`. |
| [Rotated surface code family](https://verifiedqc.github.io/leanqec-prove2me/missions.html#rotated-surface-family) | Build on the [rotated starter lemmas](#rotated-single-qubit-detection) and prove `[[d², 1, d]]` for `rotatedX`/`rotatedZ` for every `d ≥ 2`. |
| [Hyperbolic surface codes](https://verifiedqc.github.io/leanqec-prove2me/missions.html#hyperbolic-surface-dimension) | Start from the [tessellation lemmas](#closed-walk-vertex-parity). Prove `k = 2 − V + n − F` for every connected tessellation of a closed surface, which gives `k = 2 + n(1 − 2/r − 2/s)` for an `{r, s}` tessellation. |
| [Level-two concatenated Steane](https://verifiedqc.github.io/leanqec-prove2me/missions.html#concatenated-steane-2) | Build the nested checks from the [public Steane matrix](https://github.com/VerifiedQC/Lean-QEC/blob/3ecc50283caaa257c9da3a000ab57c5401039e2e/LeanQEC/Stabilizer/Examples/Steane.lean#L16-L19). Prove the exact parameters `[[49, 1, 9]]`. |

The [starter module](LeanQECContrib.lean) uses Mathlib; you do not need to build the Lean-QEC library to submit a matrix lemma. For a theorem about a full CSS code, run `lake exe cache get` and `lake build LeanQEC.Stabilizer.CSS`, then import `LeanQEC.Stabilizer.CSS` in your submission. Use `CSS_pair.param_triple_of` for the logical dimension and lower bound and supply a separate upper bound for an exact distance.

## What happens after submission

Maintainers review the Lean proof and check that the matrices match the cited construction. For results accepted into the Zoo, maintainers port the proof, credit the original PR, and regenerate the catalogue reports. Merging a submission here does not by itself change a published proof status. Submit only work you can share under the [Apache 2.0 license](LICENSE).
