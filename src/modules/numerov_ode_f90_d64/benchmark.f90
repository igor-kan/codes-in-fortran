program bench_numerov_ode_f90_d64
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nv64_types
    use m_nv64_core
    use m_nv64_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + numerov_demo(0.05_dp, 20)
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'numerov_ode_f90_d64 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_numerov_ode_f90_d64
