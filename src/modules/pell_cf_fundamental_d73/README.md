# Periodic Continued Fraction Pell Equation Solver (`pell_cf_fundamental_d73`)

> Category: **Diophantine Numerics** | Language: **Fortran 2008**

## Overview

Computes the fundamental positive solution of x^2 - d*y^2 = 1 for bounded nonsquare d by expanding the periodic continued fraction of sqrt(d) and testing its convergents.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(P) continued fraction convergent expansion over period P` |
| **Space Complexity** | `O(1) convergent state` |

## Mathematical & Safety Invariants

- Every returned solution satisfies x^2 - d*y^2 = 1 exactly.
- The returned y is the smallest positive y admitting a solution.
- Square inputs produce no solution and zero fields.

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
