program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_syn69_types
    use m_syn69_core
    use m_syn69_conc
    use m_syn69_inv
    implicit none
type(synth_res_t) :: r
    real(dp) :: a(4), x, x0, lhs, rhs
    integer :: trial, i, j
    do trial = 1, 6
        do i = 1, 4
            a(i) = real(mod(3 * trial + 2 * i, 7) - 3, dp) / 2.0_dp
        end do
        x0 = -1.0_dp + 0.4_dp * real(trial, dp)
        r = synth_divide(a, x0)
        call assert_close_dp(r%remainder, poly_eval(a, x0), 1.0e-10_dp)
        do j = 1, 3
            x = -1.0_dp + 0.5_dp * real(j, dp)
            lhs = poly_eval(r%quotient, x) * (x - x0) + r%remainder
            rhs = poly_eval(a, x)
            call assert_close_dp(lhs, rhs, 1.0e-9_dp)
        end do
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
