program bench_trapezoid_comp_f90_d1224
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_trap24_types
    use m_trap24_core
    use m_trap24_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        sink = sink + fast_l2_sq([2.0_dp, dble(it)])
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'trapezoid_comp_f90_d1224 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_trapezoid_comp_f90_d1224
