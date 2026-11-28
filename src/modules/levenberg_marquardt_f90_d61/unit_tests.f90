program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lmexp_types
    use m_lmexp_core
    use m_lmexp_inv
    use m_lmexp_val
    implicit none
block
        real(dp) :: xs(5), ys(5)
        type(lm_fit_t) :: fit
        integer :: i
        do i = 1, 5
            xs(i) = 0.5_dp * real(i - 1, dp)
            ys(i) = 2.5_dp * exp(-0.7_dp * xs(i))
        end do
        call lm_exp_fit(xs, ys, 2.0_dp, -0.5_dp, fit)
        call assert_close_dp(fit%a, 2.5_dp, 1.0e-7_dp)
        call assert_close_dp(fit%b, -0.7_dp, 1.0e-7_dp)
        call assert_close_dp(fit%sse, 0.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
