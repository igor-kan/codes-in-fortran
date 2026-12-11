# Cramer Rule 3x3 Determinant Solver (`cramer_rule_solve_d69`)

> Category: **Computational Linear Algebra** | Language: **Fortran 2008**

## Overview

Solves a dense three-by-three linear system by Cramer's rule, replacing one column of the coefficient matrix with the right-hand side per unknown and dividing by the determinant.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) four 3x3 determinant expansions for a fixed-size system` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The reported solution makes the matrix-vector residual vanish and singular coefficient matrices are rejected.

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
