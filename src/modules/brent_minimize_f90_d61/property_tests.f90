module m_bmin_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_scaled(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = 3.0_dp * (x + 0.5_dp) ** 2 - 2.0_dp
    end function f_scaled
end module m_bmin_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bmin_types
    use m_bmin_core
    use m_bmin_conc
    use m_bmin_inv
    implicit none
block
        use m_bmin_pt_fn
        type(bmin_res_t) :: narrow, wide
        narrow = brent_minimize(f_scaled, -4.0_dp, 3.0_dp, 1.0e-11_dp, 300)
        wide = brent_minimize(f_scaled, -5.0_dp, 4.0_dp, 1.0e-11_dp, 300)
        call assert_close_dp(narrow%x, -0.5_dp, 1.0e-6_dp)
        call assert_close_dp(narrow%fx, -2.0_dp, 1.0e-10_dp)
        call assert_close_dp(wide%x, narrow%x, 1.0e-6_dp)
        call assert_close_dp(wide%fx, narrow%fx, 1.0e-10_dp)
        if (narrow%x < -4.0_dp .or. narrow%x > 3.0_dp) error stop 'minimizer left bracket'
        if (wide%iters < 1) error stop 'wide bracket recorded no iterations'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
