module m_girk_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_decay(y) result(dy)
        real(dp), intent(in) :: y
        real(dp) :: dy
        dy = -5.0_dp * y
    end function f_decay

    pure function f_unit(y) result(dy)
        real(dp), intent(in) :: y
        real(dp) :: dy
        dy = y
    end function f_unit
end module m_girk_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_girk_types
    use m_girk_core
    use m_girk_inv
    use m_girk_val
    implicit none
block
        use m_girk_ut_fn
        real(dp) :: y
        y = integrate_gauss2(f_decay, 1.0_dp, 0.1_dp, 10)
        call assert_close_dp(y, exp(-5.0_dp), 1.0e-5_dp)
        y = gauss2_step(f_unit, 1.0_dp, 0.1_dp)
        call assert_close_dp(y, exp(0.1_dp), 1.0e-5_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
