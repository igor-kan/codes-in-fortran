# Berlekamp-Massey Minimal LFSR Sequence Recogniser (`berlekamp_massey_f90_d65`)

> Category: **Sequence Recurrence Analysis** | Language: **Fortran 2008**

## Overview

Finds the shortest linear-feedback shift register that generates a binary sequence by tracking the current connection polynomial, its latest discrepancy and the previous minimal register length.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) discrepancy and connection-polynomial updates over GF(2)` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The recovered connection polynomial reproduces every later sample and no register of smaller degree can do so.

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
