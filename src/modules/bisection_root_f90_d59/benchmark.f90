program bench_bisection_root_f90_d59
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisect_types
    use m_bisect_core
    use m_bisect_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + bisect_cuberoot(125.0_dp, 0.0_dp, 10.0_dp, 40)
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'bisection_root_f90_d59 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_bisection_root_f90_d59
