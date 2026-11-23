program bench_chebyshev_eval_f90_d58
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chebf_types
    use m_chebf_core
    use m_chebf_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + cheb_tk(5, 0.5_dp)
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'chebyshev_eval_f90_d58 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_chebyshev_eval_f90_d58
