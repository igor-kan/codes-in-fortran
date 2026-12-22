# Binary Matrix Rank via XOR Row Basis (`gf2_rank_xor_basis_d72`)

> Category: **Finite Field Linear Algebra** | Language: **Fortran 2008**

## Overview

Computes the rank of a binary matrix represented as packed integer row bitmasks by greedily inserting each row into a highest-pivot XOR basis over GF(2).

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C) bitwise Gaussian elimination over GF(2)` |
| **Space Complexity** | `O(C) pivot basis rows` |

## Mathematical & Safety Invariants

- The rank never exceeds the smaller of row and column counts.
- Transposing a square binary matrix preserves its rank.
- Duplicating rows or appending zero rows leaves the rank unchanged.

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
