# Tensor-Product 3-Point Gauss-Legendre 2D Quadrature (`gauss_legendre_2d_tensor_d73`)

> Category: **Numerical Quadrature** | Language: **Fortran 2008**

## Overview

Integrates a two-variable function over an axis-aligned rectangle using the 9-node tensor product of the 3-point Gauss-Legendre rule with affine interval mapping and Jacobian scaling.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) 9-point tensor quadrature on rectangles` |
| **Space Complexity** | `O(1) node and weight tables` |

## Mathematical & Safety Invariants

- Bilinear and biquadratic monomials are integrated exactly on any rectangle.
- The constant function integrates to the rectangle area.
- Degenerate rectangles are rejected as invalid.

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
