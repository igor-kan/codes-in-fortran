# Symmetric Positive-Definite Cholesky Factorisation Solver (`cholesky_solve_f90_d62`)

> Category: **Dense Linear Algebra** | Language: **Fortran 2008**

## Overview

Factors a symmetric positive-definite matrix as L L^T by column-wise square-root updates, then solves two triangular systems by forward and backward substitution while detecting loss of positive definiteness.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3 / 3) lower-triangular factorisation with O(N^2) forward and back substitutions` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The factor satisfies L L^T = A and the solution residual is at machine precision.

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
