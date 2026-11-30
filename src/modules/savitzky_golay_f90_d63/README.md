# Savitzky-Golay Local Polynomial Smoothing Filter (`savitzky_golay_f90_d63`)

> Category: **Signal Smoothing** | Language: **Fortran 2008**

## Overview

Derives Savitzky-Golay convolution weights from a local polynomial normal-equation solve and applies them as a sliding smoother that preserves low-order polynomial trends.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * W * P^2) sliding local polynomial least-squares fits` |
| **Space Complexity** | `O(W + P^2)` |

## Mathematical & Safety Invariants

- Weights are symmetric and sum to one, and the filter reproduces polynomials of degree at most the fit order.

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
