# Deterministic Monte Carlo Pi Estimator (`monte_carlo_pi_d70`)

> Category: **Stochastic Numerics** | Language: **Fortran 2008**

## Overview

Estimates the constant pi by drawing reproducible pseudo-random points inside the unit square from a linear congruential generator and forming four times the fraction that fall inside the quarter disc.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) paired pseudo-random draws over N sample points` |
| **Space Complexity** | `O(1) running hit counter` |

## Mathematical & Safety Invariants

- The estimate equals four times the hit ratio exactly.
- The reported hit count never exceeds the sample count.
- Identical seeds reproduce identical estimates.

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
