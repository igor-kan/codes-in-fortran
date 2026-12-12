# Van der Corput Radical Inverse Sequence (`van_der_corput_d70`)

> Category: **Quasi-Random Sequences** | Language: **Fortran 2008**

## Overview

Generates the first N terms of the Van der Corput low-discrepancy sequence in a chosen base by reversing the base-B digits of each index behind a decreasing radix point, giving a well-distributed unit interval sample.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * log_B N) digit reversal across N indices in base B` |
| **Space Complexity** | `O(N) output sequence` |

## Mathematical & Safety Invariants

- Every term lies inside the half-open unit interval.
- The first term equals one over the base.
- Degenerate base or nonpositive counts yield an empty sequence.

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
