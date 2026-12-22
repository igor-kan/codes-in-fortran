# Gauss-Legendre Arithmetic-Geometric Mean Pi (`agm_gauss_legendre_pi_d72`)

> Category: **Numerical Constants** | Language: **Fortran 2008**

## Overview

Computes pi with the Gauss-Legendre arithmetic-geometric mean iteration, tracking the updated arithmetic and geometric means, quarter-square correction, and final convergence gap.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) quadratic convergence iterations` |
| **Space Complexity** | `O(1) state` |

## Mathematical & Safety Invariants

- The returned value matches pi to within the requested tolerance.
- The arithmetic and geometric means converge quadratically.
- The final mean gap never exceeds the stopping tolerance.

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
