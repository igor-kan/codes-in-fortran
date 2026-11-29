program bench_jacobi_eigen_f90_d62
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jac62_types
    use m_jac62_core
    use m_jac62_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + jacobi_span(reshape([2.0_dp, 0.5_dp, 0.5_dp, 3.0_dp], [2, 2]))
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'jacobi_eigen_f90_d62 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_jacobi_eigen_f90_d62
