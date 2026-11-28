module m_dkr_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function eval_cubic(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x ** 3 - 6.0_dp * x ** 2 + 11.0_dp * x - 6.0_dp
    end function eval_cubic
end module m_dkr_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dkr_types
    use m_dkr_core
    use m_dkr_inv
    use m_dkr_val
    implicit none
block
        use m_dkr_ut_fn
        real(dp) :: c2(3), c3(4), ci(3), dmin1, dmin2
        type(dkr_res_t) :: r
        integer :: i
        c2 = [1.0_dp, -3.0_dp, 2.0_dp]
        r = durand_kerner(c2, 1.0e-12_dp, 500)
        if (r%degree /= 2) error stop 'quadratic degree mismatch'
        dmin1 = huge(1.0_dp)
        dmin2 = huge(1.0_dp)
        do i = 1, r%degree
            dmin1 = min(dmin1, abs(r%roots(i) - (1.0_dp, 0.0_dp)))
            dmin2 = min(dmin2, abs(r%roots(i) - (2.0_dp, 0.0_dp)))
        end do
        call assert_close_dp(dmin1, 0.0_dp, 1.0e-8_dp)
        call assert_close_dp(dmin2, 0.0_dp, 1.0e-8_dp)
        c3 = [1.0_dp, -6.0_dp, 11.0_dp, -6.0_dp]
        r = durand_kerner(c3, 1.0e-12_dp, 800)
        if (r%degree /= 3) error stop 'cubic degree mismatch'
        do i = 1, r%degree
            call assert_close_dp(eval_cubic(real(r%roots(i), dp)), 0.0_dp, 1.0e-7_dp)
        end do
        ci = [1.0_dp, 0.0_dp, 1.0_dp]
        r = durand_kerner(ci, 1.0e-12_dp, 800)
        dmin1 = huge(1.0_dp)
        dmin2 = huge(1.0_dp)
        do i = 1, r%degree
            dmin1 = min(dmin1, abs(r%roots(i) - (0.0_dp, 1.0_dp)))
            dmin2 = min(dmin2, abs(r%roots(i) - (0.0_dp, -1.0_dp)))
        end do
        call assert_close_dp(dmin1, 0.0_dp, 1.0e-7_dp)
        call assert_close_dp(dmin2, 0.0_dp, 1.0e-7_dp)
        call assert_close_dp(r%residual, 0.0_dp, 1.0e-7_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
