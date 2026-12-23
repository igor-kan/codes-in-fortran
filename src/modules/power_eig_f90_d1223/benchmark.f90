program bench_power_eig_f90_d1223
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwreig_types
    use m_pwreig_core
    use m_pwreig_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: a(2, 2), lam, v(2)
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
        call power_dom_eig(2, a, 20, lam, v)
        sink = sink + lam + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'power_eig_f90_d1223 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_power_eig_f90_d1223
