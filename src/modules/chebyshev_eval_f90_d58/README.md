# Three-Term Chebyshev Basis Direct Generator (`chebyshev_eval_f90_d58`)

> Category: **Spectral Bases** | Language: **Fortran 2008**

## Overview

Generates Chebyshev polynomials T_k(x) iteratively via T_{k+1}(x) = 2*x*T_k(x) - T_{k-1}(x) preserving boundedness |T_k(x)| <= 1 on [-1, 1].

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K)` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- On x in [-1, 1], every T_k(x) remains bounded inside [-1, 1] and T_k(1) == 1.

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
