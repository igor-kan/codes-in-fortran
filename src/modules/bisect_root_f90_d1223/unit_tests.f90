module m_bisec_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_sq2(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x - 2.0_dp
    end function f_sq2
end module m_bisec_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisec_types
    use m_bisec_core
    use m_bisec_inv
    use m_bisec_val
    implicit none
block
        use m_bisec_ut_fn
        real(dp) :: r
        r = bisect_root(f_sq2, 1.0_dp, 2.0_dp, 1.0e-12_dp)
        call assert_close_dp(r, sqrt(2.0_dp), 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
