# GAP, lean-elastic-stars

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Buchdahl bound: a perfect fluid star with density nonincreasing outward has compactness below 4 / 9. Source: Buchdahl, General relativistic fluid spheres, Physical Review 116 (1959), for the 4 / 9 compactness bound under its hypotheses, a perfect fluid with density nonincreasing. Status: the bound value 4 / 9 is recorded in Lean as the constant buchdahlBound, and arithmetic on the recorded value is proved in this file. The bound theorem under its hypotheses is not proved here. The landed library lean-einstein-vlasov of this program holds Buchdahl consequences for Vlasov matter. The bench problem of this library holds elastic matter, a different system.
- G2: The elastic material law design of the bench task elastic-star-compactness: an elastic material law that gives a causal star of high compactness, above a recorded threshold and below the Buchdahl bound value. Source: open. Status: stated in Lean as a recorded schema form, ElasticStarStatement, with `StarClass` as a parameter, not proved. No material law, no star, and no causality condition is defined in this file.
- G3: The geometry link: from the recorded compactness value of this file to a built star, a solution of the gravitation equations with an elastic material law, with mass and radius read from the solution and causality checked on the solution. Source: open in Lean. The recorded class is proved in this file. The solution layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: compactness positivity, doubling and additivity in the mass, the value 1 at equal mass and radius, Buchdahl bound value positivity and the bound value below 1, the candidate value comparison, and surface gravity style value positivity in its range and value 0 at c = 0.
- It states the elastic star class as a recorded schema form. It does not prove it.
- It does not solve the bench task elastic-star-compactness.
- It does not build a material law, a star, a spacetime, or a proof of the Buchdahl bound.
