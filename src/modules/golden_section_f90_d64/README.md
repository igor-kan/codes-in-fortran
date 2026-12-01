# Golden-Section Unimodal Function Minimizer (`golden_section_f90_d64`)

> Category: **Derivative-Free Optimization** | Language: **Fortran 2008**

## Overview

Locates the minimum of a unimodal real function on a bracket by golden-section interval reduction, reusing one interior evaluation per iteration and reporting the best bracket endpoint.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) bracket contractions by the reciprocal golden ratio` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The reported minimiser never worsens the bracketed objective and matches a dense reference grid within the bracket tolerance.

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
