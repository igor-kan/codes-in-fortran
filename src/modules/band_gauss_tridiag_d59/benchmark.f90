program bench_band_gauss_tridiag_d59
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bgauss_types
    use m_bgauss_core
    use m_bgauss_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: bdg(3), bof(2), brh(3), bx(3)
            bdg = [4.0_dp, 4.0_dp, 4.0_dp]; bof = [-1.0_dp, -1.0_dp]; brh = [3.0_dp, 2.0_dp, 3.0_dp]
            call ldlt_tridiag(bdg, bof, brh, bx, 3)
            sink = sink + bx(2)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'band_gauss_tridiag_d59 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_band_gauss_tridiag_d59
