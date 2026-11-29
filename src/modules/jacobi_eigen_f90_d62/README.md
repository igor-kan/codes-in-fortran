# Cyclic Jacobi Symmetric Eigenvalue Rotation Engine (`jacobi_eigen_f90_d62`)

> Category: **Matrix Eigenproblems** | Language: **Fortran 2008**

## Overview

Computes all eigenpairs of a real symmetric matrix with cyclic Jacobi plane rotations, driving the strict upper-triangle Frobenius norm to zero while accumulating the orthogonal eigenvector basis.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N^3) sweeps of orthogonal plane rotations eliminating off-diagonals` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- Eigenvalues preserve trace and Frobenius norm while eigenvectors remain orthonormal.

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
