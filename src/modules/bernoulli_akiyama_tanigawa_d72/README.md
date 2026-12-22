# Akiyama-Tanigawa Bernoulli Number Triangle (`bernoulli_akiyama_tanigawa_d72`)

> Category: **Special Functions** | Language: **Fortran 2008**

## Overview

Computes the sequence of Bernoulli numbers B_0 through B_N with the Akiyama-Tanigawa triangular algorithm, using the convention B_1 = +1/2 and returning both the requested value and its index.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) in-place triangular reciprocal recurrence` |
| **Space Complexity** | `O(N) recurrence row` |

## Mathematical & Safety Invariants

- The recurrence produces B_0 = 1, B_1 = 1/2, B_2 = 1/6, and B_4 = -1/30.
- Every odd-indexed Bernoulli number above one vanishes.
- Values agree with the classical recursive Bernoulli identity for all tested orders.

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
