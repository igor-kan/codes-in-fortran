module m_romb_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function fn_x3(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x * x
    end function fn_x3
end module m_romb_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_romb_types
    use m_romb_core
    use m_romb_inv
    use m_romb_val
    implicit none
block
        use m_romb_ut_fn
        real(dp) :: q
        q = romberg_integrate(fn_x3, 0.0_dp, 2.0_dp, 5)
        call assert_close_dp(q, 4.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
