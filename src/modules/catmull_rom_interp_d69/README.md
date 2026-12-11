# Catmull-Rom Cubic Segment Interpolator (`catmull_rom_interp_d69`)

> Category: **Polynomial Interpolation** | Language: **Fortran 2008**

## Overview

Evaluates a Catmull-Rom cubic segment through two interior control values using the two outer values to estimate central tangents, giving a smooth C1 interpolant.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) closed-form cubic blend per query on four control values` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The segment reproduces both interior control values at its endpoints and passes exactly through affine data.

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
