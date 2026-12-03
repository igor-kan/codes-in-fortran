# Complex-Step Exact Numerical Derivative Engine (`complex_step_deriv_f90_d65`)

> Category: **Numerical Differentiation** | Language: **Fortran 2008**

## Overview

Evaluates first derivatives to nearly machine precision by perturbing the argument along the imaginary axis and dividing the imaginary part of the complex function value by the step.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) single complex evaluation per derivative with no subtractive cancellation` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The complex-step estimate agrees with the analytic derivative far better than a central difference of the same function.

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
