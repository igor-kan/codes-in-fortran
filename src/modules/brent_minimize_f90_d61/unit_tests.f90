module m_bmin_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_parab(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = (x - 2.0_dp) ** 2 + 1.0_dp
    end function f_parab

    pure function f_negcos(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = -cos(x)
    end function f_negcos
end module m_bmin_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bmin_types
    use m_bmin_core
    use m_bmin_inv
    use m_bmin_val
    implicit none
block
        use m_bmin_ut_fn
        type(bmin_res_t) :: r
        r = brent_minimize(f_parab, 0.0_dp, 5.0_dp, 1.0e-10_dp, 200)
        call assert_close_dp(r%x, 2.0_dp, 1.0e-6_dp)
        call assert_close_dp(r%fx, 1.0_dp, 1.0e-10_dp)
        if (r%iters < 1) error stop 'parabola required no iterations'
        r = brent_minimize(f_negcos, -1.0_dp, 1.0_dp, 1.0e-10_dp, 200)
        call assert_close_dp(r%x, 0.0_dp, 1.0e-6_dp)
        call assert_close_dp(r%fx, -1.0_dp, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
