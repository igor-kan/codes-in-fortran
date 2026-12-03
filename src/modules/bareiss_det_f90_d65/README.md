# Bareiss Fraction-Free Integer Determinant Solver (`bareiss_det_f90_d65`)

> Category: **Computational Linear Algebra** | Language: **Fortran 2008**

## Overview

Computes the exact determinant of an integer matrix with Bareiss fraction-free elimination, pivoting on a nonzero column entry so every intermediate quotient remains an exact integer.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) exact elimination with O(1) extra integer work per update` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The fraction-free determinant equals the cofactor expansion and is multiplicative over integer matrix products.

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
