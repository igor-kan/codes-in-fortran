# Levinson Recursion Symmetric Toeplitz Linear Solver (`levinson_toeplitz_f90_d63`)

> Category: **Structured Linear Systems** | Language: **Fortran 2008**

## Overview

Solves a symmetric Toeplitz linear system from its first column with the Levinson-Durbin recursion, updating forward and backward prediction vectors and the current solution at every order.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) reflection-coefficient recursion for a symmetric Toeplitz system` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The solution residual is at rounding level and order-one and order-two results match closed forms.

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
