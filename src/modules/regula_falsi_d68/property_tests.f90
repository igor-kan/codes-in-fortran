program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rf68_types
    use m_rf68_core
    use m_rf68_conc
    use m_rf68_inv
    implicit none
type(falsi_res_t) :: r
    real(dp) :: lo, hi
    integer :: trial
    do trial = 1, 6
        lo = -1.0_dp + 0.2_dp * real(trial, dp)
        hi = lo + 3.0_dp
        r = regula_falsi(3, lo, hi, 1.0e-10_dp, 5000)
        if (.not. r%converged) error stop 'regula falsi property failed'
        if (r%resid > 1.0e-8_dp) error stop 'regula falsi property residual'
        call assert_close_dp(r%root, 1.5213797068045676_dp, 1.0e-7_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
