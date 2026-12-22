program bench_gf2_rank_xor_basis_d72
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gfr72_types
    use m_gfr72_core
    use m_gfr72_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + gfr_demo()
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'gf2_rank_xor_basis_d72 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_gf2_rank_xor_basis_d72
