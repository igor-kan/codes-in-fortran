program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ols69_types
    use m_ols69_core
    use m_ols69_conc
    use m_ols69_inv
    implicit none
type(ols_res_t) :: r
    real(dp) :: xs(20), ys(20), a, b
    integer :: trial, i
    do trial = 1, 6
        a = -2.0_dp + 0.5_dp * real(trial, dp)
        b = 0.25_dp * real(trial, dp) - 1.0_dp
        do i = 1, 20
            xs(i) = 0.5_dp * real(i, dp) - 3.0_dp
            ys(i) = a + b * xs(i)
        end do
        r = ols_fit(xs, ys)
        if (.not. r%ok) error stop 'ols property failed'
        call assert_close_dp(r%slope, b, 1.0e-10_dp)
        call assert_close_dp(r%intercept, a, 1.0e-10_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
