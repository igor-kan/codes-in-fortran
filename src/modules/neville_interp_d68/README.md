# Neville Polynomial Interpolation (`neville_interp_d68`)

> Category: **Polynomial Interpolation** | Language: **Fortran 2008**

## Overview

Evaluates the unique interpolating polynomial through sorted nodes at a query point via Neville's incremental tableau, refining lower-degree estimates into the full-degree interpolant.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) incremental tableau over N nodes` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The interpolant reproduces every node value exactly and evaluates affine data exactly at every point.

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
