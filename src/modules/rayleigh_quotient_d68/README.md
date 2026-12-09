# Rayleigh Quotient Power Iteration (`rayleigh_quotient_d68`)

> Category: **Eigenvalue Algorithms** | Language: **Fortran 2008**

## Overview

Estimates the dominant eigenpair of a symmetric matrix by repeated matrix-vector multiplication normalized to unit length, reporting the Rayleigh quotient as the eigenvalue estimate.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K N^2) matrix-vector products for K iterations on an N by N matrix` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The converged vector is unit norm and its Rayleigh quotient matches the dominant eigenvalue.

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
