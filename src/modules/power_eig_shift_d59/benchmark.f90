program bench_power_eig_shift_d59
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_eigsh_types
    use m_eigsh_core
    use m_eigsh_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: l1, l2
            call sym2_eigs(5.0_dp, 2.0_dp, 4.0_dp, l1, l2)
            sink = sink + l1
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'power_eig_shift_d59 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_power_eig_shift_d59
