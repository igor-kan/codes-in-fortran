# Shift-Free Power Iteration Dominant Eigenpair Solver (`power_iteration_f90_d62`)

> Category: **Matrix Eigenproblems** | Language: **Fortran 2008**

## Overview

Extracts the dominant eigenpair of a real matrix by repeatedly normalising matvec iterates and evaluating the Rayleigh quotient, terminating on the residual of the eigen-equation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N^2) matrix-vector power iteration with Rayleigh quotient tracking` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Returned vector has unit 2-norm and its Rayleigh quotient residual is below tolerance.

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
