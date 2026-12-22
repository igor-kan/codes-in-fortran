# Cyclic Kaczmarz Row-Projection Linear Solver (`kaczmarz_row_projection_d72`)

> Category: **Iterative Linear Solvers** | Language: **Fortran 2008**

## Overview

Solves small consistent linear systems A x = b by cyclically projecting the current iterate orthogonally onto each hyperplane defined by a matrix row until the maximum residual falls below tolerance.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * M * N) cyclic orthogonal projections` |
| **Space Complexity** | `O(N) iterate vector` |

## Mathematical & Safety Invariants

- The converged iterate satisfies every row equation to within tolerance.
- Uniformly scaling all rows and the right-hand side leaves the solution unchanged.
- A zero right-hand side returns the zero vector with zero residual.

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
