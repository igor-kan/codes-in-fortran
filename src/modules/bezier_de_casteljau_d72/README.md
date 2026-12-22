# De Casteljau Bezier Curve Point and Tangent Evaluator (`bezier_de_casteljau_d72`)

> Category: **Geometric Modeling** | Language: **Fortran 2008**

## Overview

Evaluates a planar Bezier curve and its derivative at a parameter value using the de Casteljau repeated linear interpolation triangle on the control polygon and its first differences.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) triangular corner-cutting evaluation` |
| **Space Complexity** | `O(N) control-point work buffers` |

## Mathematical & Safety Invariants

- The curve interpolates its first and last control points at parameters zero and one.
- The derivative at both endpoints equals degree times the adjacent control difference.
- Quadratic evaluations match the closed-form Bernstein polynomial and derivative.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `types.f90` | Stage 01 |
| `errors.f90` | Stage 02 |
| `interface.f90` | Stage 03 |
| `core.f90` | Stage 04 |
| `validation.f90` | Stage 05 |
| `fast_path.f90` | Stage 06 |
| `concurrent.f90` | Stage 07 |
| `invariants.f90` | Stage 08 |
| `unit_tests.f90` | Stage 09 |
| `property_tests.f90` | Stage 10 |
| `benchmark.f90` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
gfortran -std=f2008 -O2 -Wall types.f90 errors.f90 interface.f90 core.f90 validation.f90 fast_path.f90 concurrent.f90 invariants.f90 unit_tests.f90 -o test_f90 && ./test_f90
```

---
© 2026 Igor Kan
