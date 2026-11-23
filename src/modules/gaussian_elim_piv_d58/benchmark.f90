program bench_gaussian_elim_piv_d58
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gepp_types
    use m_gepp_core
    use m_gepp_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: ba(2, 2), bb(2), bx(2)
            ba = reshape([0.0_dp, 2.0_dp, 1.0_dp, 1.0_dp], [2, 2]); bb = [3.0_dp, 5.0_dp]
            call gepp_solve(ba, bb, bx, 2)
            sink = sink + bx(1)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'gaussian_elim_piv_d58 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_gaussian_elim_piv_d58
