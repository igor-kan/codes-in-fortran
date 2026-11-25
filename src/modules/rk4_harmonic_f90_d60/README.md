# Fourth-Order Runge-Kutta Symplectic-Energy Harmonic Oscillator (`rk4_harmonic_f90_d60`)

> Category: **ODE Integration** | Language: **Fortran 2008**

## Overview

Integrates second-order harmonic oscillator y'' = -omega^2 y as a coupled first-order state vector and tracks Hamiltonian energy drift.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) 4-stage classical RK4 step integration` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Total mechanical energy (v^2 + omega^2 x^2)/2 remains conserved within O(dt^4).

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
