# Orthonormal DCT-II Forward and DCT-III Inverse Transform (`dct_orthonormal_f90_d66`)

> Category: **Discrete Transforms** | Language: **Fortran 2008**

## Overview

Computes the orthonormal discrete cosine transform of type II directly from its cosine kernel and inverts it with the matching type III sum, preserving Euclidean energy exactly.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) direct cosine summation with O(N) coefficient storage` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The transform is an involution up to inverse order and the coefficient energy equals the signal energy (Parseval).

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
