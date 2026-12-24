program bench_householder_qr_f90_d1224
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hqr24_types
    use m_hqr24_core
    use m_hqr24_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: a(3, 2), q(3, 3), r(3, 2)
        a = reshape([1.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp], [3, 2])
        call hh_qr(3, 2, a, q, r)
        sink = sink + r(1, 1) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'householder_qr_f90_d1224 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_householder_qr_f90_d1224
