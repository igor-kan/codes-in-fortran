program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rch68_types
    use m_rch68_core
    use m_rch68_conc
    use m_rch68_inv
    implicit none
type(richardson_res_t) :: r
    real(dp) :: x
    integer :: trial
    do trial = 1, 8
        x = -1.0_dp + 0.25_dp * real(trial, dp)
        r = richardson_deriv(1, x, 0.25_dp, 5)
        call assert_close_dp(r%deriv, 2.0_dp * x, 1.0e-9_dp)
        r = richardson_deriv(2, x, 0.1_dp, 5)
        call assert_close_dp(r%deriv, cos(x), 1.0e-8_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
