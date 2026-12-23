# Jacobi Symbol via Quadratic Reciprocity (`jacobi_symbol_reciprocity_d73`)

> Category: **Number Theory** | Language: **Fortran 2008**

## Overview

Evaluates the Jacobi symbol (a/n) for odd positive n using repeated factor-of-two extraction and quadratic reciprocity, returning zero for even moduli or non-coprime numerators.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) binary reduction with reciprocity sign flips` |
| **Space Complexity** | `O(1) integer state` |

## Mathematical & Safety Invariants

- The symbol is multiplicative in the numerator for every odd modulus.
- The symbol is zero exactly when the numerator and modulus share a factor.
- Odd coprime pairs satisfy the quadratic reciprocity sign law.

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
