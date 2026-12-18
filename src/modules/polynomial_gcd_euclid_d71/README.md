# Euclidean Polynomial Greatest Common Divisor (`polynomial_gcd_euclid_d71`)

> Category: **Polynomial Algebra** | Language: **Fortran 2008**

## Overview

Computes the monic greatest common divisor of two real polynomials in ascending coefficient order by repeated long-division remainders until the remainder degree drops below zero.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(D^2) pseudo-division remainder chain over bounded degrees` |
| **Space Complexity** | `O(D) fixed coefficient storage` |

## Mathematical & Safety Invariants

- The returned divisor of two nonzero polynomials is monic.
- The greatest common divisor divides both inputs with zero remainder.
- The divisor degree never exceeds the smaller input degree.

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
