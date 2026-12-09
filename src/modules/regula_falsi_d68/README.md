# Regula Falsi False-Position Root Finder (`regula_falsi_d68`)

> Category: **Nonlinear Root Solvers** | Language: **Fortran 2008**

## Overview

Refines a sign-changing bracket by linearly interpolating the secant line to the endpoints and replacing the endpoint whose value shares the new sign, retaining the bracket throughout.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) function evaluations with O(1) state per bracket update` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The maintained bracket always contains a root and the residual at the reported point falls below the tolerance.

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
