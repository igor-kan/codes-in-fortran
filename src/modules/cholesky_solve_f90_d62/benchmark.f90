program bench_cholesky_solve_f90_d62
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chol62_types
    use m_chol62_core
    use m_chol62_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + chol_sol_sum(reshape([4.0_dp, 2.0_dp, 2.0_dp, 3.0_dp], [2, 2]), [10.0_dp, 8.0_dp])
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'cholesky_solve_f90_d62 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_cholesky_solve_f90_d62
