# Two-Stage Gauss-Legendre Implicit Runge-Kutta Integrator (`gauss_implicit_rk_f90_d61`)

> Category: **ODE Integration** | Language: **Fortran 2008**

## Overview

Advances autonomous ODEs with the two-stage fourth-order Gauss-Legendre collocation rule, solving the coupled stage equations by fixed-point iteration.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * I) fixed-point stage solve with fourth-order collocation` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Global error converges at fourth order under step halving on smooth trajectories.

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
