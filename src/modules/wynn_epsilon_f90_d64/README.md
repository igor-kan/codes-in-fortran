# Wynn Epsilon Sequence Acceleration Extrapolator (`wynn_epsilon_f90_d64`)

> Category: **Series Acceleration** | Language: **Fortran 2008**

## Overview

Accelerates a sequence of partial sums with Wynn's epsilon algorithm, filling the reciprocal-difference table and returning the highest reliable even-order extrapolant.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) epsilon-table entries with one reciprocal per computed entry` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- For geometric partial sums the accelerated estimate recovers the infinite-series limit and never exceeds the final partial-sum error.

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
