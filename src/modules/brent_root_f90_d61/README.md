# Brent-Dekker Inverse-Quadratic Bracketing Root Finder (`brent_root_f90_d61`)

> Category: **Nonlinear Root Solvers** | Language: **Fortran 2008**

## Overview

Locates a bracketed scalar root by alternating inverse quadratic interpolation, secant steps, and guaranteed bisection so convergence is never worse than bisection.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) superlinear inverse-quadratic interpolation with bisection fallback` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Returned root satisfies |f(root)| <= 1e-12 and stays inside the original bracket.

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
