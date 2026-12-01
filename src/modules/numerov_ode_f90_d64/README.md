# Numerov Sixth-Order Harmonic ODE Integrator (`numerov_ode_f90_d64`)

> Category: **ODE Integration** | Language: **Fortran 2008**

## Overview

Integrates the harmonic oscillator y'' = -k^2 y with the Numerov three-term recurrence, seeding the second sample from a high-order series expansion and advancing in O(h^6) accuracy.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) three-term recurrence with O(h^6) local truncation error` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Integrated samples track the analytic cosine solution and halving the step lowers the maximum error sharply.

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
