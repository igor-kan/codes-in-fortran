program bench_trapezoidal_romberg_d57
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_romb_types
    use m_romb_core
    use m_romb_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + romberg_exp01(0.0_dp, 1.0_dp, 4)
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'trapezoidal_romberg_d57 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_trapezoidal_romberg_d57
