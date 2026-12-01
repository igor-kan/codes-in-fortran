# Walsh-Hadamard Orthogonal Butterfly Transform (`walsh_hadamard_f90_d64`)

> Category: **Orthogonal Transforms** | Language: **Fortran 2008**

## Overview

Applies the unnormalised Walsh-Hadamard transform to real signals with an in-place butterfly ladder and provides the scaled inverse that recovers the original samples.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) in-place radix-2 butterfly stages` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The transform is an involution up to a factor of N and preserves the sum of the input in its first coefficient.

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
