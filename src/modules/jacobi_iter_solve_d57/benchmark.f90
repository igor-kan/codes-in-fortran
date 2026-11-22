program bench_jacobi_iter_solve_d57
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jacit_types
    use m_jacit_core
    use m_jacit_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: ba(2, 2), bb(2), bx(2)
            ba = reshape([5.0_dp, 1.0_dp, 1.0_dp, 5.0_dp], [2, 2]); bb = [6.0_dp, 6.0_dp]
            call jacobi_solve(ba, bb, bx, 2, 20)
            sink = sink + bx(1)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'jacobi_iter_solve_d57 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_jacobi_iter_solve_d57
