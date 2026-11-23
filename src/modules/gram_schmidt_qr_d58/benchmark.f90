program bench_gram_schmidt_qr_d58
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gsqr_types
    use m_gsqr_core
    use m_gsqr_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: ba(3, 2), bq(3, 2), br(2, 2)
            ba = reshape([1.0_dp,1.0_dp,0.0_dp, 1.0_dp,0.0_dp,1.0_dp], [3,2])
            call mgs_qr_3x2(ba, bq, br)
            sink = sink + br(2, 2)
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'gram_schmidt_qr_d58 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_gram_schmidt_qr_d58
