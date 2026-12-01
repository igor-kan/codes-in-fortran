# Graeffe Root-Squaring Polynomial Mapper (`graeffe_root_squaring_f90_d64`)

> Category: **Polynomial Root Finding** | Language: **Fortran 2008**

## Overview

Squares every root of a real polynomial in one round by splitting coefficients into even and odd parts and forming the difference of their squared images, allowing repeated root-squaring iterations.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(D^2) coefficient convolutions per squaring round for degree D` |
| **Space Complexity** | `O(D)` |

## Mathematical & Safety Invariants

- Each squaring preserves degree and normalises the constant coefficient while the leading-to-constant magnitude ratio is raised to the power of two.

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
