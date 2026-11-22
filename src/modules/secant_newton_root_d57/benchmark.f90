program bench_secant_newton_root_d57
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nroot_types
    use m_nroot_core
    use m_nroot_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + newton_nth_root(10.0_dp, 2, 3.0_dp, 12)
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'secant_newton_root_d57 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_secant_newton_root_d57
