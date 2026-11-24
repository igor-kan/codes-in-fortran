program bench_fft_naive_dft_f90_d59
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dftf_types
    use m_dftf_core
    use m_dftf_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: bx(4)
            bx = [1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp]
            sink = sink + dft_parseval_energy(bx, 4)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'fft_naive_dft_f90_d59 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_fft_naive_dft_f90_d59
