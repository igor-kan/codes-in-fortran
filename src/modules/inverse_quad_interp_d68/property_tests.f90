program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_iqi68_types
    use m_iqi68_core
    use m_iqi68_conc
    use m_iqi68_inv
    implicit none
type(iqi_res_t) :: r
    real(dp) :: a
    integer :: trial
    do trial = 1, 6
        a = 1.0_dp + 0.05_dp * real(trial, dp)
        r = inverse_quadratic(1, a, 2.0_dp, 1.5_dp, 1.0e-12_dp, 200)
        if (.not. r%converged) error stop 'inverse quadratic property failed'
        call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-8_dp)
        if (r%resid > 1.0e-9_dp) error stop 'inverse quadratic property residual'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
