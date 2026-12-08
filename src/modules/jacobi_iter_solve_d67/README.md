# Jacobi Iterative Linear System Solver (`jacobi_iter_solve_d67`)

> Category: **Computational Linear Algebra** | Language: **Fortran 2008**

## Overview

Solves a diagonally dominant linear system with the Jacobi stationary iteration, updating every component from the previous sweep and stopping on the maximum component change.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K*N^2) sweeps with O(N) state per iteration` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The converged iterate drives the matrix residual to the tolerance and the identity system returns its right-hand side.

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
