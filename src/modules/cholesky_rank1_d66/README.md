# Cholesky Rank-One Update and Downdate Engine (`cholesky_rank1_d66`)

> Category: **Computational Linear Algebra** | Language: **Fortran 2008**

## Overview

Factors a symmetric positive-definite matrix into a lower Cholesky triangle and applies symmetric rank-one updates or downdates directly to that triangle without refactorising the full matrix.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) in-place triangular update or downdate after an O(N^2) factorisation` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The updated triangle reproduces A +/- v*v^T and a downdate with the same vector recovers the original factor.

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
