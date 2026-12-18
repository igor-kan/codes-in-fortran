# Binary Exponentiation of Dense 2x2 Matrices (`matrix_power_binary_d71`)

> Category: **Matrix Computations** | Language: **Fortran 2008**

## Overview

Raises a real 2x2 matrix to a nonnegative integer power by repeated squaring, multiplying the accumulator whenever the current bit of the exponent is set while squaring the running base matrix.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) squaring steps with O(1) 2x2 matrix products` |
| **Space Complexity** | `O(1) fixed 2x2 state` |

## Mathematical & Safety Invariants

- Raising any matrix to the zeroth power yields the identity matrix.
- Powers obey A^m * A^n = A^(m + n) for nonnegative exponents.
- The first exponentiation step reproduces the original matrix.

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
