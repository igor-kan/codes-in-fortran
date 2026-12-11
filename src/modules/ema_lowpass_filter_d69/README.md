# Exponential Moving Average Low-Pass Filter (`ema_lowpass_filter_d69`)

> Category: **Signal Processing** | Language: **Fortran 2008**

## Overview

Smooths a discrete signal with a first-order exponential moving average, blending each new sample against the running filtered value by a fixed smoothing factor.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) recursive first-order update over N samples` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Constant inputs remain unchanged, the output stays inside the input range, and the smoothing factor one reproduces the last sample.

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
