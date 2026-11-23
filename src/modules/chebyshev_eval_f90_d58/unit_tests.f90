program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chebf_types
    use m_chebf_core
    use m_chebf_inv
    use m_chebf_val
    implicit none
block
        real(dp) :: x, exact_t4
        x = 0.6_dp
        exact_t4 = 8.0_dp * (x**4) - 8.0_dp * (x**2) + 1.0_dp
        call assert_close_dp(cheb_tk(4, x), exact_t4, 1.0e-12_dp)
        call assert_close_dp(cheb_tk(5, 1.0_dp), 1.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
