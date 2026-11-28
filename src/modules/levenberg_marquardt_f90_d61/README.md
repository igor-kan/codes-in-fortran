# Damped Levenberg-Marquardt Exponential Curve Fitter (`levenberg_marquardt_f90_d61`)

> Category: **Nonlinear Least Squares** | Language: **Fortran 2008**

## Overview

Fits y = a*exp(b*x) to paired data by solving damped normal equations and adapting the Levenberg-Marquardt trust parameter on each accepted or rejected step.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N) analytic-Jacobian damped Gauss-Newton iterations` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Exact synthetic data is recovered to within 1e-7 in both fitted parameters.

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
