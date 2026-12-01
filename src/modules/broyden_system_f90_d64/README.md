# Broyden Rank-One Quasi-Newton System Solver (`broyden_system_f90_d64`)

> Category: **Nonlinear Systems** | Language: **Fortran 2008**

## Overview

Solves a two-equation nonlinear system by Broyden's rank-one secant update, replacing repeated Jacobian evaluations with a corrected approximate Jacobian while monitoring the residual maximum norm.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) iterations with O(1) dense 2x2 Jacobian updates per step` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Converged iterates satisfy both residual equations to tolerance and reproduce the analytic root.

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
