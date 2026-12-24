program bench_jacobi_lin_f90_d1224
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jacl24_types
    use m_jacl24_core
    use m_jacl24_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([4.0_dp, 1.0_dp, 1.0_dp, 4.0_dp], [2, 2])
        b = [5.0_dp, 5.0_dp]
        call jacobi_solve(2, a, b, x, 15)
        sink = sink + x(1) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'jacobi_lin_f90_d1224 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_jacobi_lin_f90_d1224
