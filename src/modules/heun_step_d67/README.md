# Heun Explicit Two-Stage ODE Integrator (`heun_step_d67`)

> Category: **Ordinary Differential Equations** | Language: **Fortran 2008**

## Overview

Integrates a scalar initial-value problem with Heun's explicit predictor-corrector pair, averaging the initial slope and a forward Euler predicted slope for second-order accuracy.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) two-stage slope evaluations across N time steps` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The integrator advances the independent variable exactly and its error on a smooth problem falls quadratically under step halving.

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
