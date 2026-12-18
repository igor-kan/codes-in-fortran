# Unrestricted Integer Partition Counting DP (`integer_partition_count_d71`)

> Category: **Combinatorial Numerics** | Language: **Fortran 2008**

## Overview

Counts the unrestricted integer partitions p(N) of a nonnegative integer by filling a one-dimensional table where each part size is allowed to combine with previously formed smaller sums.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) denomination-outer coin-change partition table` |
| **Space Complexity** | `O(N) partition-count accumulator` |

## Mathematical & Safety Invariants

- Partition counts satisfy p(0) = 1 and p(1) = 1.
- The count matches the generalized pentagonal number recurrence for all tested orders.
- Partition counts are strictly increasing from order two onward.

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
