module m_tsq_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_x4(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x * x * x
    end function f_x4

    pure function f_invsqrt(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = 1.0_dp / sqrt(1.0_dp - x * x)
    end function f_invsqrt
end module m_tsq_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tsq_types
    use m_tsq_core
    use m_tsq_inv
    use m_tsq_val
    implicit none
block
        use m_tsq_ut_fn
        type(quad_res_t) :: q
        q = tanh_sinh(f_x4, 4)
        call assert_close_dp(q%val, 0.4_dp, 1.0e-12_dp)
        q = tanh_sinh(f_invsqrt, 5)
        call assert_close_dp(q%val, acos(-1.0_dp), 1.0e-7_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
