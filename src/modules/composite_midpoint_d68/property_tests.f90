program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mid68_types
    use m_mid68_core
    use m_mid68_conc
    use m_mid68_inv
    implicit none
type(midpoint_res_t) :: r
    real(dp) :: a, b, exact
    integer :: trial
    do trial = 1, 8
        a = -1.0_dp + 0.25_dp * real(trial, dp)
        b = a + 2.0_dp
        exact = (b - a) + 0.5_dp * (b * b - a * a)
        r = midpoint_rule(4, a, b, trial)
        call assert_close_dp(r%integral, exact, 1.0e-11_dp)
        call assert_close_dp(r%h, (b - a) / real(trial, dp), 1.0e-12_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
