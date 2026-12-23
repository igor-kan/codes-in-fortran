program bench_clenshaw_cheb_f90_d1223
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_clens_types
    use m_clens_core
    use m_clens_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: c(4)
        c = [1.0_dp, 0.5_dp, 0.25_dp, 0.125_dp]
        sink = sink + clenshaw_eval(4, c, 0.3_dp) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'clenshaw_cheb_f90_d1223 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_clenshaw_cheb_f90_d1223
