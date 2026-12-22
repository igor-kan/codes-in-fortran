# Signed Stirling Numbers of the First Kind Table (`stirling_first_kind_d72`)

> Category: **Combinatorial Numerics** | Language: **Fortran 2008**

## Overview

Builds signed Stirling numbers of the first kind s(n, k) from the falling factorial polynomial recurrence s(n, k) = s(n-1, k-1) - (n-1) s(n-1, k) for bounded orders.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) falling-factorial recurrence build` |
| **Space Complexity** | `O(N^2) bounded integer table` |

## Mathematical & Safety Invariants

- The sum of absolute values in row n equals n factorial.
- The diagonal entry s(n, n) always equals one.
- Every row entry s(n, 0) vanishes for positive n.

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
