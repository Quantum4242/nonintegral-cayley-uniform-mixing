# Nonintegral Cayley Graphs with Instantaneous Uniform Mixing
# 具有瞬时均匀混合的非整数谱 Cayley 图

[English paper (PDF)](paper/cayley-en.pdf) · [中文论文（PDF）](paper/cayley-zh.pdf) · [Verification](VERIFICATION.md)

## Result

For every prime p ≥ 5 and n ≥ 3, an explicit connected simple unweighted Cayley graph on (Z/pZ)^(2n), of degree n p²(p−1)²/2 + 2, has global instantaneous uniform mixing at 2π/p². Its adjacency has an irrational eigenvalue, whose propagator eigenphase at that time has infinite multiplicative order. A concrete example has 15,625 vertices and degree 602.

This gives counterexamples to:
- Mullin (2013), Conjecture 9.1.1 (nonexistence on (Z/qZ)^d for q ≥ 5).
- Godsil–Zhan (2017), Section 12, Question 3 (integrality of the adjacency spectrum).
- Coutinho–Guo (2024), Open Problem 3.1 (root-of-unity spectrum of the propagator), equivalently the exact return assertion of Physics Commons PC-91354.

The time in this construction is a rational multiple of π. Neither Godsil–Zhan Q4 nor Mullin 9.1.2 is disproved.

## 结论

对于任意素数 p≥5、整数 n≥3，本文显式构造初等阿贝尔群上的连通无权简单 Cayley 图，在同一正时刻实现全局瞬时均匀混合，同时具有无理邻接特征值与非单位根演化特征值。由此否定上述三项原始开放问题。本文未否定混合时刻为 π 的有理倍数的猜想。

## Reproducibility / 复现

- Main Lean theorem: [CayleyAnswer.counterexample_family](lean/CayleyAnswer.lean), using Mathlib's actual simple graph, adjacency and complex matrix exponential.
- [CayleyPublication](lean/CayleyPublication.lean) verifies vertex and neighbour-set counts.
- 15/15 project modules compiled from empty project-object state and replayed by the stock LeanChecker. Standard-only axiom report. Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
- [Actual recorded replay](evidence/fresh-replay.log). [Independent small-case check](evidence/verify_cyclic.py) is diagnostic, not the proof.
- See [replay instructions](VERIFICATION.md), [attributions](REFERENCES.md), [rights](RIGHTS.md). The analytic extensions in the paper are distinguished from the machine-checked main theorem.

This is an independently reproducible research manuscript, not a claim of journal peer review. No personal byline; collaborative AI-use declaration appears in both manuscripts.
