# Vandermonde System Solver via Newton Divided Differences (`vandermonde_newton_d66`)

> Category: **Polynomial Interpolation** | Language: **Fortran 2008**

## Overview

Solves the dense Vandermonde system V*c = b by forming Newton divided differences and expanding the Newton basis into monomial coefficients, then reports the maximum nodal residual.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) divided-difference table plus O(N^2) Newton-to-monomial expansion` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The recovered monomial coefficients reproduce every right-hand-side sample and the residual vanishes to working precision.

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
