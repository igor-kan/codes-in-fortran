# Damped PageRank Power Iteration with Dangling Mass (`pagerank_power_iter_d72`)

> Category: **Network Numerics** | Language: **Fortran 2008**

## Overview

Computes stationary PageRank scores of a small weighted directed graph by repeated damped power updates with uniform teleportation and redistribution of dangling-node mass.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * N^2) matrix-vector power sweeps` |
| **Space Complexity** | `O(N) rank vector state` |

## Mathematical & Safety Invariants

- The rank vector sums to one after convergence.
- Every converged rank entry is strictly positive.
- A symmetric directed cycle produces uniform ranks across all nodes.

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
