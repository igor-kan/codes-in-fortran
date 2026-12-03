# Gegenbauer Ultraspherical Polynomial Recurrence (`gegenbauer_recurrence_f90_d65`)

> Category: **Orthogonal Polynomials** | Language: **Fortran 2008**

## Overview

Evaluates Gegenbauer (ultraspherical) polynomials and their coefficient series through the stable three-term recurrence that specialises to Legendre polynomials at lambda = 1/2 and Chebyshev-U at lambda = 1.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) three-term recurrence for degree N at a single argument` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The recurrence reproduces the Legendre and Chebyshev-U special cases and obeys the parity identity C_n(-x) = (-1)^n C_n(x).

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
