program bench_sor_relax_poisson_d59
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sor1d_types
    use m_sor1d_core
    use m_sor1d_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: bu(5)
            call sor_laplace_1d(bu, 5, 0.0_dp, 4.0_dp, 1.3_dp, 25)
            sink = sink + bu(3)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'sor_relax_poisson_d59 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_sor_relax_poisson_d59
