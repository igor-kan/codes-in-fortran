# Clenshaw Backward Recurrence Chebyshev Series Evaluator (`clenshaw_cheb_f90_d1223`)

> Category: **Spectral Approximation** | Language: **Fortran 2008**

## Overview

Evaluates truncated Chebyshev expansions sum c_k T_k(x) stably via Clenshaw's backward recurrence on [-1, 1].

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) backward three-term recurrence without powers` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Matches explicit T_0..T_3 Chebyshev polynomials to machine precision.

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
