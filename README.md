# lean-elastic-stars

[![Lean](https://github.com/richardsondx/lean-elastic-stars/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-elastic-stars/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Elastic star compactness in Lean. The library builds the recorded problem-level layer of the elastic star compactness problem: the compactness of a star is recorded as M / R, the Buchdahl bound value as 4 / 9, and a surface gravity style value as c / (1 - 2 * c), a rational form in the compactness. It proves the compactness positivity at positive data, doubling and additivity in the mass, and the value 1 at equal mass and radius, the Buchdahl bound value positivity and the bound value below 1, the recorded candidate compactness value 2 / 5 below the bound value, and the surface gravity style value positivity in its range and value 0 at c = 0. It states the elastic star class as a recorded schema form with a named parameter. No elastic material law, no star solution, and no compactness result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problem at the level of the recorded problem-level class: compactness algebra and bound value arithmetic, with the elastic matter layer as a recorded schema form. The recount records an elastic grep at 0 files in Physics in Lean, and it records a borderline call for this bench task, named below. This pilot builds the missing problem-level layer only. The landed gravitation library of this program is named as background: lean-einstein-vlasov holds Buchdahl consequences for Vlasov matter. The bench problem holds elastic matter and asks for a material law. The matter differs, and the system differs. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. An elastic star needs a material law and a solution of the gravitation equations with that law. This library records the problem-level layer of that area only. The Vlasov matter layer of this program sits in its own library. The layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the recount records the borderline call for this bench task, and an elastic grep at 0 files in Physics in Lean before this library. lean-einstein-vlasov of this program holds Buchdahl consequences for Vlasov matter. The bench problem holds elastic matter and asks for a material law, a different system. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## What Lean has checked

Nine named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `compactness_pos` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded compactness is positive at positive data.
- `compactness_double_M` in [lean/ElasticStars.lean](lean/ElasticStars.lean): doubling the mass doubles the recorded compactness.
- `compactness_add_M` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded compactness is additive in the mass.
- `compactness_self` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded compactness at equal mass and radius is 1. The radius is nonzero, a hypothesis of the theorem.
- `buchdahlBound_pos` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded Buchdahl bound value is positive.
- `buchdahlBound_lt_one` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded Buchdahl bound value is below 1.
- `candidate_lt_buchdahlBound` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded candidate compactness value 2 / 5 is below the recorded Buchdahl bound value. Arithmetic on recorded values.
- `gravValue_pos` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded surface gravity style value is positive in the range 0 < c with 2 * c < 1.
- `gravValue_zero` in [lean/ElasticStars.lean](lean/ElasticStars.lean): the recorded surface gravity style value at c = 0 is 0.

One statement sits in the same file, stated and not proved:

- `ElasticStarStatement`: a recorded schema form of the elastic star class, bench task elastic-star-compactness. `StarClass` is a parameter that marks a compactness value as the compactness of a causal elastic star in the recorded class. The schema says a compactness value exists in the recorded class above zero and below the recorded Buchdahl bound value.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded compactness class: positivity, doubling, and additivity in the mass, and the value 1 at equal mass and radius.
- The recorded bound value class: positivity of the Buchdahl bound value, the bound value below 1, and the candidate value comparison.
- The recorded surface gravity style class: positivity in its range, and the value 0 at c = 0.
- A recorded schema form, in Lean, of the elastic star class.

## What this project does not claim

- It does not build an elastic material law, a star, or a solution of the gravitation equations, and it does not prove a compactness result for any built star.
- It does not prove the Buchdahl bound. The bound value 4 / 9 is a recorded constant, and the theorems about it are arithmetic on recorded values.
- It does not rebuild the gravitation library of this program. That library holds Buchdahl consequences for Vlasov matter, a different system from the elastic matter of this bench task.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build ElasticStars
```

Exit 0, no sorry. The check compiles lean/ElasticStars.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

The recount records an elastic grep at 0 files in Physics in Lean, and it records the borderline call for this bench task. lean-einstein-vlasov of this program holds Buchdahl consequences for Vlasov matter. The bench problem holds elastic matter and asks for a material law, a different system. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-elastic-stars,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-elastic-stars: Elastic star compactness in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-elastic-stars}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
