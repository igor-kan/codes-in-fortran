# Brent Bounded Scalar Minimizer with Parabolic-Golden Section Search (`brent_minimize_f90_d61`)

> Category: **Nonlinear Optimization** | Language: **Fortran 2008**

## Overview

Locates a bracketed scalar minimum by alternating inverse parabolic interpolation with golden-section bisection while preserving a three-point bracket at every accepted trial.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) parabolic interpolation with guaranteed golden-section fallback` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Returned abscissa stays inside the original bracket and improves monotonically toward the analytic minimizer.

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
