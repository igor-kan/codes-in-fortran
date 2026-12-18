# Three-Term Recurrence Tridiagonal Determinant (`tridiagonal_determinant_d71`)

> Category: **Matrix Computations** | Language: **Fortran 2008**

## Overview

Evaluates the determinant of a tridiagonal matrix from its diagonal, subdiagonal, and superdiagonal entries using the three-term continuant recurrence and reports the matrix order alongside the value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) forward recurrence over N diagonal entries` |
| **Space Complexity** | `O(N) recurrence buffer` |

## Mathematical & Safety Invariants

- The recurrence reproduces the closed-form determinant for small orders.
- Scaling every matrix entry by a scalar multiplies the determinant by that scalar to the order.
- A diagonal matrix yields the product of its diagonal entries.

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
