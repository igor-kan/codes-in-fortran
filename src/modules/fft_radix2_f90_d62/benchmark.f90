program bench_fft_radix2_f90_d62
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fft62_types
    use m_fft62_core
    use m_fft62_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + fft_peak_mag(cmplx([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp, 5.0_dp, 6.0_dp, 7.0_dp, 8.0_dp], 0.0_dp, dp))
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'fft_radix2_f90_d62 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_fft_radix2_f90_d62
