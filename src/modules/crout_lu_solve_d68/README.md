# Crout LU Decomposition Linear Solver (`crout_lu_solve_d68`)

> Category: **Computational Linear Algebra** | Language: **Fortran 2008**

## Overview

Factors a dense matrix into lower and unit-upper triangular factors by Crout's column sweep and solves the resulting system by forward and back substitution.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) Crout factorization with O(N^2) storage` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The factorization reproduces the original matrix and the solution residual vanishes for nonsingular systems.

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
