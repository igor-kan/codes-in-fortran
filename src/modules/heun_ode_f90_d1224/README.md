# Heun Predictor-Corrector Second-Order ODE Integrator (`heun_ode_f90_d1224`)

> Category: **ODE Integration** | Language: **Fortran 2008**

## Overview

Integrates linear decay y' = -k * y using Heun's second-order predictor-corrector stencil.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) improved-Euler RK2 exponential decay integration` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Matches exact analytical decay exp(-k * T) within O(dt^2).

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
