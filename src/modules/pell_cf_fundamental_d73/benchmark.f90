program bench_pell_cf_fundamental_d73
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sp7_types
    use m_sp7_core
    use m_sp7_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + sp7_demo()
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'pell_cf_fundamental_d73 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_pell_cf_fundamental_d73
