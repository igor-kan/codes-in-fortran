program bench_jacobi_eig_f90_d60
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jaceig_types
    use m_jaceig_core
    use m_jaceig_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
        real(dp) :: mat(2, 2), ev(2), vec(2, 2)
        mat = reshape([4.0_dp, 1.0_dp, 1.0_dp, 4.0_dp], [2, 2])
        call jacobi_sym_eig(2, mat, ev, vec)
        sink = sink + ev(1) + dble(it) * 1.0e-6_dp
    end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'jacobi_eig_f90_d60 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_jacobi_eig_f90_d60
