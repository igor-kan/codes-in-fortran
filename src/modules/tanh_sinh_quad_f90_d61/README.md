# Double-Exponential Tanh-Sinh Endpoint-Singular Quadrature (`tanh_sinh_quad_f90_d61`)

> Category: **Numerical Quadrature** | Language: **Fortran 2008**

## Overview

Transforms the unit interval by x = tanh((pi/2) sinh t) so endpoint singular integrands decay double-exponentially and a trapezoidal rule attains near machine accuracy.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(J) trapezoidal double-exponential node summation with halving step` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Integrates smooth polynomials and the integrable endpoint singularity 1/sqrt(1-x^2) to high precision.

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
