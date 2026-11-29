program bench_power_iteration_f90_d62
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwr62_types
    use m_pwr62_core
    use m_pwr62_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + power_demo(reshape([4.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2]))
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'power_iteration_f90_d62 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_power_iteration_f90_d62
