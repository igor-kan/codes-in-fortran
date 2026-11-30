# LSQR Golub-Kahan Bidiagonal Least-Squares Solver (`lsqr_least_squares_f90_d63`)

> Category: **Iterative Linear Solvers** | Language: **Fortran 2008**

## Overview

Solves dense least-squares problems by Golub-Kahan bidiagonalization and the Paige-Saunders LSQR recurrence, updating a short-recurrence solution vector while monitoring the residual estimate.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * (M * N)) bidiagonalization steps with O(N) vector recurrences` |
| **Space Complexity** | `O(M + N)` |

## Mathematical & Safety Invariants

- Converged solutions satisfy the normal equations to tolerance on consistent systems.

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
