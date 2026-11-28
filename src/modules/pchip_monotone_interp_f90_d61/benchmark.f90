program bench_pchip_monotone_interp_f90_d61
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pchip_types
    use m_pchip_core
    use m_pchip_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + fast_l2_sq([3.0_dp, dble(it)])
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'pchip_monotone_interp_f90_d61 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_pchip_monotone_interp_f90_d61
