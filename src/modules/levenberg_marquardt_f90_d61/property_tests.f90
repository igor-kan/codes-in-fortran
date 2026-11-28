program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lmexp_types
    use m_lmexp_core
    use m_lmexp_conc
    use m_lmexp_inv
    implicit none
block
        real(dp) :: xs(6), ys(6)
        type(lm_fit_t) :: fit
        integer :: i
        do i = 1, 6
            xs(i) = 0.4_dp * real(i - 1, dp)
            ys(i) = 4.2_dp * exp(0.35_dp * xs(i))
        end do
        call lm_exp_fit(xs, ys, 3.0_dp, 0.5_dp, fit)
        call assert_close_dp(fit%a, 4.2_dp, 1.0e-6_dp)
        call assert_close_dp(fit%b, 0.35_dp, 1.0e-6_dp)
        call assert_close_dp(exp_sse(xs, ys, fit%a, fit%b), 0.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
