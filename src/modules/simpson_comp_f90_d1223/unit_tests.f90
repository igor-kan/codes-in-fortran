module m_simps_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_poly3(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = 3.0_dp * x * x * x + 2.0_dp * x
    end function f_poly3
end module m_simps_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_simps_types
    use m_simps_core
    use m_simps_inv
    use m_simps_val
    implicit none
block
        use m_simps_ut_fn
        real(dp) :: q
        q = simpson_13(f_poly3, 0.0_dp, 2.0_dp, 4)
        call assert_close_dp(q, 16.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
