# Halley Cubic-Convergence Scalar Root Finder (`halley_cubic_f90_d66`)

> Category: **Nonlinear Root Solvers** | Language: **Fortran 2008**

## Overview

Solves scalar equations with Halley's third-order method, combining the function value, its first derivative and its second derivative into one rational correction per iteration.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) iterations with O(1) function, first- and second-derivative evaluations per step` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Converged roots satisfy the residual tolerance and a single step from an accurate seed reduces the error by roughly its cube.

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
