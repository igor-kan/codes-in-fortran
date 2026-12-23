# Sherman-Morrison Rank-One Inverse Update (`sherman_morrison_update_d73`)

> Category: **Matrix Inverse Updates** | Language: **Fortran 2008**

## Overview

Updates a 3x3 matrix inverse after a rank-one perturbation A + u*v^T using the Sherman-Morrison formula, rejecting vanishing denominators and reporting the product residual.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) rank-one outer-product inverse correction for N=3` |
| **Space Complexity** | `O(N^2) updated inverse matrix` |

## Mathematical & Safety Invariants

- The updated inverse multiplied by the perturbed matrix equals identity to tolerance.
- A zero update vector leaves the original inverse unchanged.
- A singular denominator is rejected without producing an inverse.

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
