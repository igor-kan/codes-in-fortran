program bench_horner_poly_deriv_d57
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_horn_types
    use m_horn_core
    use m_horn_fast
    implicit none
    integer :: it
    real(dp) :: t0, t1, sink
    sink = 0.0_dp
    call cpu_time(t0)
    do it = 1, 100
        block
            real(dp) :: bc(3), bv, bd
            bc = [1.0_dp, 2.0_dp, 3.0_dp]
            call horner_val_deriv(bc, 3, 2.0_dp, bv, bd)
            sink = sink + bv + bd
        end block
    end do
    call cpu_time(t1)
    print '(A,F10.4,A,ES12.4)', 'horner_poly_deriv_d57 ms=', (t1 - t0) * 1000.0_dp, ' sink=', sink
end program bench_horner_poly_deriv_d57
