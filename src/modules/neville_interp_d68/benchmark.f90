program bench_neville_interp_d68
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nvl68_types
    use m_nvl68_core
    use m_nvl68_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + neville_demo()
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'neville_interp_d68 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_neville_interp_d68
