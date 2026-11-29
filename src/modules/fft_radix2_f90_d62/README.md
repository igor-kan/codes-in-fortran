# Iterative Radix-2 Cooley-Tukey FFT with Inverse Transform (`fft_radix2_f90_d62`)

> Category: **Spectral Transforms** | Language: **Fortran 2008**

## Overview

Implements an in-place decimation-in-time radix-2 FFT using bit-reversal permutation and twiddle-factor butterfly stages, together with a conjugate-based inverse transform and Parseval energy check.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) bit-reversal permutation plus log N butterfly stages` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Forward-then-inverse transform reproduces the input and Parseval energy is conserved.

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
