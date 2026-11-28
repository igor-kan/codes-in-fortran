module m_girk_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_growth(y) result(dy)
        real(dp), intent(in) :: y
        real(dp) :: dy
        dy = y
    end function f_growth
end module m_girk_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_girk_types
    use m_girk_core
    use m_girk_conc
    use m_girk_inv
    implicit none
block
        use m_girk_pt_fn
        real(dp) :: coarse, fine, err_c, err_f
        coarse = integrate_gauss2(f_growth, 1.0_dp, 0.1_dp, 10)
        fine = integrate_gauss2(f_growth, 1.0_dp, 0.05_dp, 20)
        err_c = abs(coarse - exp(1.0_dp))
        err_f = abs(fine - exp(1.0_dp))
        if (err_f >= err_c) error stop 'halving did not reduce error'
        if (err_c / max(err_f, 1.0e-16_dp) < 8.0_dp) error stop 'order below four'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
