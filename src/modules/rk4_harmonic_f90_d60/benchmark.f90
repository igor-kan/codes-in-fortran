program bench_rk4_harmonic_f90_d60
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4_types
    use m_rk4_core
    use m_rk4_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: x, v
        x = 1.0_dp; v = 0.0_dp
        call rk4_step_harm(1.0_dp, 0.01_dp, x, v)
        sink = sink + x + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'rk4_harmonic_f90_d60 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_rk4_harmonic_f90_d60
