module m_ndd_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_cubic(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = 2.0_dp * x ** 3 - 3.0_dp * x ** 2 + x - 5.0_dp
    end function f_cubic

    pure function f_exp(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = exp(x)
    end function f_exp
end module m_ndd_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ndd_types
    use m_ndd_core
    use m_ndd_inv
    use m_ndd_val
    implicit none
block
        use m_ndd_ut_fn
        real(dp) :: xk(5), yk(5)
        type(ndd_res_t) :: r
        integer :: i
        do i = 1, 5
            xk(i) = real(i - 1, dp)
            yk(i) = f_cubic(xk(i))
        end do
        r = newton_divided_diff(xk, yk, 2.5_dp)
        call assert_close_dp(r%value, f_cubic(2.5_dp), 1.0e-10_dp)
        call assert_close_dp(r%coef(1), yk(1), 1.0e-12_dp)
        if (r%n /= 5) error stop 'node count mismatch'
        do i = 1, 5
            r = newton_divided_diff(xk, yk, xk(i))
            call assert_close_dp(r%value, yk(i), 1.0e-10_dp)
        end do
        do i = 1, 5
            xk(i) = 0.25_dp * real(i - 1, dp)
            yk(i) = f_exp(xk(i))
        end do
        r = newton_divided_diff(xk, yk, 0.5_dp)
        call assert_close_dp(r%value, exp(0.5_dp), 1.0e-6_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
