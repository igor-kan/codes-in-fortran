# Lentz Modified Continued-Fraction Evaluator (`lentz_continued_frac_f90_d65`)

> Category: **Continued Fractions** | Language: **Fortran 2008**

## Overview

Evaluates general continued fractions with the modified Lentz forward recurrence, guarding vanishing numerators and denominators while converging to the infinite fraction value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) forward recurrence with two safeguarded auxiliary ratios per term` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Every returned value matches the exact backward evaluation of a terminating fraction and the square-root fraction approaches its algebraic limit.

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
