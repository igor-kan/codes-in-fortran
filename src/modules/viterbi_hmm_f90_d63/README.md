# Viterbi Log-Domain Hidden Markov Most-Likely Path Decoder (`viterbi_hmm_f90_d63`)

> Category: **Dynamic Programming** | Language: **Fortran 2008**

## Overview

Decodes the most likely hidden state sequence of a discrete hidden Markov model in the log domain by a forward max-plus trellis recursion and back-pointer traceback.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(S^2 * T) trellis dynamic program with back-pointer reconstruction` |
| **Space Complexity** | `O(S * T)` |

## Mathematical & Safety Invariants

- Reported score equals the brute-force maximum over all state paths and matches the decoded path log-probability.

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
