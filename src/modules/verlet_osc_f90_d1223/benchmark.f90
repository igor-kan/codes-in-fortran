program bench_verlet_osc_f90_d1223
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vlet_types
    use m_vlet_core
    use m_vlet_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: x, v
        x = 1.0_dp; v = 0.0_dp
        call verlet_step(1.0_dp, 0.01_dp, x, v)
        sink = sink + x + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'verlet_osc_f90_d1223 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_verlet_osc_f90_d1223
