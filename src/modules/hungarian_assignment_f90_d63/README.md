# Kuhn-Munkres Hungarian Minimum-Cost Assignment Solver (`hungarian_assignment_f90_d63`)

> Category: **Combinatorial Optimization** | Language: **Fortran 2008**

## Overview

Solves rectangular minimum-cost assignment problems by padding to a square matrix and running the Hungarian method with row and column dual potentials and alternating shortest-slack augmenting paths.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(S^3) dual-potential shortest-slack augmentation on a padded square matrix` |
| **Space Complexity** | `O(S^2)` |

## Mathematical & Safety Invariants

- The assignment is a partial permutation of real columns and its recomputed cost equals the reported optimum.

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
