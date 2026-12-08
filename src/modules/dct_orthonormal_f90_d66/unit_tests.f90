program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dc66_types
    use m_dc66_core
    use m_dc66_inv
    use m_dc66_val
    implicit none
block
        real(dp) :: x(4), y(4)
        type(dct_res_t) :: r
        x = [1.0_dp, 0.0_dp, 0.0_dp, 0.0_dp]
        r = dct_forward(x)
        call assert_close_dp(r%coeffs(1), 0.5_dp, 1.0e-12_dp)
        call assert_close_dp(r%coeffs(2), 0.6532814824381883_dp, 1.0e-12_dp)
        call assert_close_dp(r%coeffs(3), 0.5_dp, 1.0e-12_dp)
        call assert_close_dp(r%coeffs(4), 0.2705980500730985_dp, 1.0e-12_dp)
        y = dct_inverse(r%coeffs)
        call assert_close_dp(maxval(abs(y - x)), 0.0_dp, 1.0e-12_dp)
        x = [3.0_dp, 3.0_dp, 3.0_dp, 3.0_dp]
        r = dct_forward(x)
        call assert_close_dp(r%coeffs(1), 6.0_dp, 1.0e-12_dp)
        call assert_close_dp(maxval(abs(r%coeffs(2:4))), 0.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%energy, 36.0_dp, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
