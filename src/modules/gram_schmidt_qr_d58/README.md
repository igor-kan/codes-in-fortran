# Modified Gram-Schmidt Orthonormal Q*R Factorization (`gram_schmidt_qr_d58`)

> Category: **Linear Algebra** | Language: **Fortran 2008**

## Overview

Orthonormalizes columns via Modified Gram-Schmidt projections returning Q and upper-triangular R with A = Q * R.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N^2)` |
| **Space Complexity** | `O(M * N)` |

## Mathematical & Safety Invariants

- Q columns satisfy Q^T * Q == I and Q * R == A within 1e-11.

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
