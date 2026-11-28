module m_brent_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_quad(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x - 2.0_dp
    end function f_quad

    pure function f_cosx(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = cos(x) - x
    end function f_cosx
end module m_brent_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_brent_types
    use m_brent_core
    use m_brent_inv
    use m_brent_val
    implicit none
block
        use m_brent_ut_fn
        type(brent_res_t) :: r
        r = brent_root(f_quad, 0.0_dp, 2.0_dp, 1.0e-12_dp, 100)
        call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-10_dp)
        call assert_close_dp(abs(r%fval), 0.0_dp, 1.0e-10_dp)
        r = brent_root(f_cosx, 0.0_dp, 1.0_dp, 1.0e-12_dp, 100)
        call assert_close_dp(r%root, 0.7390851332151607_dp, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
