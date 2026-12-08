# Goertzel Single-Bin DFT with Exact Phase Recovery (`goertzel_bin_f90_d66`)

> Category: **Discrete Transforms** | Language: **Fortran 2008**

## Overview

Evaluates one DFT bin with the Goertzel second-order recurrence, removes the recurrence phase rotation and returns the complex coefficient, magnitude and argument in a single pass over the samples.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) second-order recurrence per frequency bin with O(1) state` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Each bin agrees with the direct DFT sum to working precision and the summed bin powers satisfy Parseval.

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
