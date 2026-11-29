# Householder QR Least-Squares Coefficient Solver (`householder_qr_f90_d62`)

> Category: **Dense Linear Algebra** | Language: **Fortran 2008**

## Overview

Factors a tall real matrix into an implicit orthogonal reflector product and upper-triangular factor, then solves the least-squares normal equations by forward reflector application and back substitution.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N^2) Householder reflector factorisation plus triangular back substitution` |
| **Space Complexity** | `O(M * N)` |

## Mathematical & Safety Invariants

- Solved coefficients satisfy the normal equations and R is strictly upper triangular.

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
