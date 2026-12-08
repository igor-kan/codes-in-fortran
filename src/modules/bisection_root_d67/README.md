# Bisection Interval Root Finder (`bisection_root_d67`)

> Category: **Nonlinear Root Solvers** | Language: **Fortran 2008**

## Overview

Locates a scalar root by repeatedly bisecting a bracket whose endpoint function values change sign, reporting the midpoint, residual and remaining interval width.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) iterations halving a sign-change bracket to the tolerance` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- A converged root lies inside the final bracket and the bracket width shrinks geometrically toward the tolerance.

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
