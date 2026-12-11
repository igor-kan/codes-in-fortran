# Ordinary Least Squares Line Fit (`linear_regression_ols_d69`)

> Category: **Statistical Estimation** | Language: **Fortran 2008**

## Overview

Fits the slope and intercept of a straight line to paired samples by the closed-form ordinary least squares normal equations, rejecting degenerate designs with zero variance.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single-pass accumulation of sums over N paired samples` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Exact affine samples recover their slope and intercept, the residual vanishes on them, and zero-variance abscissas are rejected.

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
