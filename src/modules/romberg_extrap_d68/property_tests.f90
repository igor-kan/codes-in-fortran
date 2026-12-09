program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rmb68_types
    use m_rmb68_core
    use m_rmb68_conc
    use m_rmb68_inv
    implicit none
type(romberg_res_t) :: r
    real(dp) :: a, b, exact
    integer :: trial
    do trial = 1, 8
        a = -1.0_dp + 0.2_dp * real(trial, dp)
        b = a + 1.5_dp
        exact = (b ** 3 - a ** 3) / 3.0_dp
        r = romberg_rule(1, a, b, 6)
        call assert_close_dp(r%integral, exact, 1.0e-10_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
