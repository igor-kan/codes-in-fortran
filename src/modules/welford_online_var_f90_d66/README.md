# Welford Online Mean and Variance Accumulator (`welford_online_var_f90_d66`)

> Category: **Statistical Computing** | Language: **Fortran 2008**

## Overview

Accumulates the running mean and second central moment of a data stream with Welford's recurrence, exposing unbiased sample variance and an exact pairwise merge for split or parallel batches.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) streaming updates with O(1) state and O(1) pairwise merge` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Shifted data keeps its variance, scaled data scales variance by the square, and merging split batches reproduces the whole-batch moments.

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
