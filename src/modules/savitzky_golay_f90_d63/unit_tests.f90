module m_sg63_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sg63_types
    implicit none
contains
    pure function interior_gap(got, want, h) result(g)
        real(dp), intent(in) :: got(:), want(:)
        integer, intent(in) :: h
        real(dp) :: g
        integer :: i
        g = 0.0_dp
        do i = h + 1, size(got) - h
            g = max(g, abs(got(i) - want(i)))
        end do
    end function interior_gap
end module m_sg63_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sg63_types
    use m_sg63_core
    use m_sg63_inv
    use m_sg63_val
    implicit none
block
        use m_sg63_ut, only: interior_gap
        real(dp) :: coef(5), y(11), want(11)
        type(sg_res_t) :: r
        integer :: i
        coef = sg_coefs(2, 2)
        call assert_close_dp(coef(1), -3.0_dp / 35.0_dp, 1.0e-12_dp)
        call assert_close_dp(coef(2), 12.0_dp / 35.0_dp, 1.0e-12_dp)
        call assert_close_dp(coef(3), 17.0_dp / 35.0_dp, 1.0e-12_dp)
        call assert_close_dp(coef(4), 12.0_dp / 35.0_dp, 1.0e-12_dp)
        call assert_close_dp(coef(5), -3.0_dp / 35.0_dp, 1.0e-12_dp)
        y = 5.0_dp
        r = sg_smooth(y, 2, 2)
        call assert_close_dp(interior_gap(r%smoothed, y, 2), 0.0_dp, 1.0e-12_dp)
        do i = 1, 11
            want(i) = real(i, dp)**2
        end do
        r = sg_smooth(want, 2, 2)
        call assert_close_dp(interior_gap(r%smoothed, want, 2), 0.0_dp, 1.0e-10_dp)
        do i = 1, 11
            want(i) = 3.0_dp * real(i, dp) - 2.0_dp
        end do
        r = sg_smooth(want, 2, 1)
        call assert_close_dp(interior_gap(r%smoothed, want, 2), 0.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%smoothed(1), want(1), 0.0_dp)
        call assert_close_dp(r%smoothed(11), want(11), 0.0_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
