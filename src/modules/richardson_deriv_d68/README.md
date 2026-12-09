# Richardson Extrapolation Numerical Derivative (`richardson_deriv_d68`)

> Category: **Numerical Differentiation** | Language: **Fortran 2008**

## Overview

Approximates a first derivative with central differences at geometrically refined steps and applies Richardson extrapolation to cancel successive even-order truncation terms.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(2^L) function evaluations with O(L^2) tableau for L levels` |
| **Space Complexity** | `O(L^2)` |

## Mathematical & Safety Invariants

- The extrapolated derivative matches analytic slopes and the error estimate shrinks under refinement.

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
