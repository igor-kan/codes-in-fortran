# Symplectic Velocity-Verlet Harmonic Oscillator (`verlet_oscillator_d58`)

> Category: **Symplectic Mechanics** | Language: **Fortran 2008**

## Overview

Integrates Newton harmonic motion x'' = -x preserving discrete total Hamiltonian energy H = 0.5*(x^2 + v^2) over long trajectories.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(steps) time-reversible O(dt^2)` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Energy drift after 200 steps stays bounded within 1e-4 cleanly.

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
