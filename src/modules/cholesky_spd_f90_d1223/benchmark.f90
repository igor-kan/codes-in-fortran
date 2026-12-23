program bench_cholesky_spd_f90_d1223
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chold_types
    use m_chold_core
    use m_chold_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: a(2, 2), l(2, 2)
        a = reshape([9.0_dp, 3.0_dp, 3.0_dp, 5.0_dp], [2, 2])
        call cholesky_factor(2, a, l)
        sink = sink + l(2, 2) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'cholesky_spd_f90_d1223 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_cholesky_spd_f90_d1223
