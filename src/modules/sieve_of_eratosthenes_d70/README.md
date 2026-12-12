# Eratosthenes Prime Sieve Enumeration (`sieve_of_eratosthenes_d70`)

> Category: **Number Theory** | Language: **Fortran 2008**

## Overview

Enumerates every prime not exceeding a bound by marking multiples of each surviving candidate starting from its square, collecting the unmarked indices into an ascending prime list.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log log N) marking over the first N integers` |
| **Space Complexity** | `O(N) logical sieve flags` |

## Mathematical & Safety Invariants

- The reported prime list is strictly increasing.
- Every reported value is prime and every prime below the bound appears.
- Bounds below two produce an empty prime list.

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
