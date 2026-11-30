program bench_viterbi_hmm_f90_d63
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vit63_types
    use m_vit63_core
    use m_vit63_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        sink = sink + vit_default()
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'viterbi_hmm_f90_d63 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_viterbi_hmm_f90_d63
