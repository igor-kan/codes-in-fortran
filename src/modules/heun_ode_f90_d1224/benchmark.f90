program bench_heun_ode_f90_d1224
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_heun24_types
    use m_heun24_core
    use m_heun24_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        sink = sink + heun_decay(1.0_dp, 1.0_dp, 0.01_dp, 10) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'heun_ode_f90_d1224 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_heun_ode_f90_d1224
