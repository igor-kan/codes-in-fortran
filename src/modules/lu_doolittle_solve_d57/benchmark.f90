program bench_lu_doolittle_solve_d57
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_doolu_types
    use m_doolu_core
    use m_doolu_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: ba(2, 2), bb(2), bx(2)
            ba = reshape([3.0_dp, 1.0_dp, 2.0_dp, 4.0_dp], [2, 2]); bb = [7.0_dp, 9.0_dp]
            call lu_solve(ba, bb, bx, 2)
            sink = sink + bx(1)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'lu_doolittle_solve_d57 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_lu_doolittle_solve_d57
