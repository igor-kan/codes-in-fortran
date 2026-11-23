program bench_rk2_midpoint_ode_d58
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk2m_types
    use m_rk2m_core
    use m_rk2m_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + rk2_midpoint(1.0_dp, 0.5_dp, 0.02_dp, 50)
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'rk2_midpoint_ode_d58 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_rk2_midpoint_ode_d58
