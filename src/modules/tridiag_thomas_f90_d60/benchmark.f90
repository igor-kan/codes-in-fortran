program bench_tridiag_thomas_f90_d60
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tdma_types
    use m_tdma_core
    use m_tdma_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: a(4), b(4), c(4), d(4), x(4)
        a = [0.0_dp, -1.0_dp, -1.0_dp, -1.0_dp]
        b = [4.0_dp, 4.0_dp, 4.0_dp, 4.0_dp]
        c = [-1.0_dp, -1.0_dp, -1.0_dp, 0.0_dp]
        d = [3.0_dp, 2.0_dp, 2.0_dp, 3.0_dp]
        call solve_tridiag(4, a, b, c, d, x)
        sink = sink + x(1) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'tridiag_thomas_f90_d60 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_tridiag_thomas_f90_d60
