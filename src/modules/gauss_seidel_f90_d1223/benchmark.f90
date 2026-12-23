program bench_gauss_seidel_f90_d1223
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gseid_types
    use m_gseid_core
    use m_gseid_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([5.0_dp, 1.0_dp, 1.0_dp, 5.0_dp], [2, 2])
        b = [6.0_dp, 6.0_dp]
        call gauss_seidel_solve(2, a, b, x, 10)
        sink = sink + x(1) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'gauss_seidel_f90_d1223 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_gauss_seidel_f90_d1223
