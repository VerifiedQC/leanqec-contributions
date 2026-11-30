# Contribute to the LeanQEC Zoo

This is the public submission repository for the [LeanQEC Zoo](https://verifiedqc.github.io/leanqec-prove2me/). It uses a pinned revision of the public [Lean-QEC library](https://github.com/VerifiedQC/Lean-QEC). You can work on a mission and submit a pull request without access to the private catalogue repository.

## Get started

1. [Fork this repository](https://github.com/VerifiedQC/leanqec-contributions/fork) and clone your fork. Install Lean with [elan](https://github.com/leanprover/elan#installation). The `lean-toolchain` file selects the version.
2. From your clone, download only the Mathlib cache needed by the starter and build it. Open the folder in VS Code with the Lean extension if you want the live goal view.

   ```sh
   lake exe cache get Mathlib.Data.ZMod.Basic Mathlib.InformationTheory.Hamming Mathlib.LinearAlgebra.Matrix.ToLin
   lake build LeanQECContrib
   ```
3. Pick a mission below. Create a branch and add one file under `submissions/` with `import LeanQECContrib` at the top. For example, check a file named `Iceberg.lean` with:

   ```sh
   lake env lean -DwarningAsError=true submissions/Iceberg.lean
   ```

4. Push your branch to your fork and [open a pull request](https://github.com/VerifiedQC/leanqec-contributions/compare) against this repository's `main`. On GitHub, use **compare across forks** to select your branch. Include the mission link, the result you proved, the construction reference, and the exact check command you ran.

Use the existing definitions of code and distance. Do not add `sorry`, `admit`, `native_decide`, or new axioms. Add `#print axioms` for the main theorem(s) in your submission. Keep the starter statements unchanged and include any new helper lemmas in your own file.

## Pick a mission

| Mission | Where to start |
| --- | --- |
| [Iceberg code family](https://verifiedqc.github.io/leanqec-prove2me/missions.html#iceberg-family) | **Starter.** Prove `LeanQECContrib.IcebergOrthogonalityGoal` for the all-ones check, or continue to the rank and distance bounds in the mission. |
| [Rectangular quantum parity](https://verifiedqc.github.io/leanqec-prove2me/missions.html#rectangular-quantum-parity) | Define the two checks from the repetition-block construction linked in the mission. Show that they encode one logical qubit with exact distance `min a b` for `a, b ≥ 2`. |
| [Quantum Hamming family](https://verifiedqc.github.io/leanqec-prove2me/missions.html#quantum-hamming-family) | Index the columns by nonzero binary vectors; prove CSS orthogonality, the ranks, and the exact distance `3`. |
| [Level-two concatenated Steane](https://verifiedqc.github.io/leanqec-prove2me/missions.html#concatenated-steane-2) | Build the nested checks from the [public Steane matrix](https://github.com/VerifiedQC/Lean-QEC/blob/3ecc50283caaa257c9da3a000ab57c5401039e2e/LeanQEC/Stabilizer/Examples/Steane.lean#L16-L19). Prove the exact parameters `[[49, 1, 9]]`. |
| [BB288 distance](https://verifiedqc.github.io/leanqec-prove2me/missions.html#mission-LeanQEC.Stabilizer.Examples.BB.BB288) | **Research.** `LeanQECContrib.BB288ZGoal` and `LeanQECContrib.BB288XGoal` state the two weight lower bounds for the [published BB288 construction](https://arxiv.org/abs/2308.07915). Prove either side or submit a reusable lemma for it. No need to build the public library's BB288 example. |

The [starter module](LeanQECContrib.lean) uses Mathlib; you do not need to build the Lean-QEC library to submit a matrix lemma. For a theorem about a full CSS code, run `lake exe cache get` and `lake build LeanQEC.Stabilizer.CSS`, then import `LeanQEC.Stabilizer.CSS` in your submission. Use `CSS_pair.param_triple_of` for the logical dimension and lower bound and supply a separate upper bound for an exact distance.

## What happens after submission

Maintainers review the Lean proof and check that the matrices match the cited construction. For results accepted into the Zoo, maintainers port the proof, credit the original PR, and regenerate the catalogue reports. Merging a submission here does not by itself change a published proof status. Submit only work you can share under the [Apache 2.0 license](LICENSE).
