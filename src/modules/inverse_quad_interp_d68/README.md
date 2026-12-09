# Inverse Quadratic Interpolation Root Finder (`inverse_quad_interp_d68`)

> Category: **Nonlinear Root Solvers** | Language: **Fortran 2008**

## Overview

Advances a scalar root search by interpolating the inverse function through the three most recent points, giving superlinear convergence without analytic derivatives.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) function evaluations with O(1) three-point state` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Converged iterates drive the function residual below tolerance and distinct starting triples reach the same simple root.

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
