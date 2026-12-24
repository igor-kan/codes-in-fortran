program bench_lagrange_eval_f90_d1224
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lag24_types
    use m_lag24_core
    use m_lag24_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: xs(3), ys(3)
        xs = [0.0_dp, 1.0_dp, 2.0_dp]
        ys = [0.0_dp, 1.0_dp, 4.0_dp]
        sink = sink + lagrange_at(3, xs, ys, 1.5_dp) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'lagrange_eval_f90_d1224 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_lagrange_eval_f90_d1224
