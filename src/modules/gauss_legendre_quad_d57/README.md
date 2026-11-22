# 3-Point Gauss-Legendre High-Accuracy Quadrature (`gauss_legendre_quad_d57`)

> Category: **Numerical Quadrature** | Language: **Fortran 2008**

## Overview

Integrates scalar polynomials up to degree 5 identically on [a, b] using exact 3-point Legendre roots +/-sqrt(3/5), 0 and weights 5/9, 8/9, 5/9.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) 3-node degree-5 exact integration` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- 3-point Gauss-Legendre recovers exact integral of x^4 + x^2 cleanly.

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
