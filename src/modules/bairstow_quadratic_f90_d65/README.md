# Bairstow Quadratic-Factor Polynomial Extractor (`bairstow_quadratic_f90_d65`)

> Category: **Polynomial Root Finding** | Language: **Fortran 2008**

## Overview

Extracts a real quadratic factor x^2 + p*x + q from a real polynomial by Bairstow's simultaneous Newton iteration on the synthetic-division remainder and the analytic 2x2 Jacobian of that remainder.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) Newton iterations on a 2x2 residual with O(D) synthetic-division passes per step` |
| **Space Complexity** | `O(D)` |

## Mathematical & Safety Invariants

- A converged factor leaves a synthetic-division remainder below the relative tolerance and reproduces a genuine divisor of the input polynomial.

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
