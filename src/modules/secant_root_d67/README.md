# Secant Method Secant-Line Root Finder (`secant_root_d67`)

> Category: **Nonlinear Root Solvers** | Language: **Fortran 2008**

## Overview

Finds a scalar root by extrapolating the secant line through the two most recent iterates, needing no analytic derivative and updating both bracket points each step.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) function evaluations with O(1) state per iteration` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Converged roots drive the function value below the tolerance and independent starting pairs reach the same root.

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
