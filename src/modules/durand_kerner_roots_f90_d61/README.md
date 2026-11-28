# Durand-Kerner Simultaneous Complex Polynomial Root Finder (`durand_kerner_roots_f90_d61`)

> Category: **Polynomial Root Finding** | Language: **Fortran 2008**

## Overview

Extracts every complex root of a real-coefficient polynomial at once from a circle of roots of unity, applying the Weierstrass correction against the product of all other current root estimates.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * N^2) simultaneous Weierstrass corrections for N roots` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- For real coefficients the returned multiset is closed under conjugation and every root satisfies |p(z)| <= 1e-7.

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
