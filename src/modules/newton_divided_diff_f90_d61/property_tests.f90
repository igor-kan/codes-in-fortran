module m_ndd_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_quartic(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x ** 4 - 2.0_dp * x ** 3 + 0.5_dp * x ** 2 - x + 3.0_dp
    end function f_quartic
end module m_ndd_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ndd_types
    use m_ndd_core
    use m_ndd_conc
    use m_ndd_inv
    implicit none
block
        use m_ndd_pt_fn
        real(dp) :: xa(5), ya(5), xb(6), yb(6), xq
        type(ndd_res_t) :: ra, rb
        integer :: i
        do i = 1, 5
            xa(i) = -2.0_dp + real(i - 1, dp)
            ya(i) = f_quartic(xa(i))
        end do
        do i = 1, 6
            xb(i) = -2.5_dp + 0.9_dp * real(i - 1, dp)
            yb(i) = f_quartic(xb(i))
        end do
        do i = 1, 9
            xq = -2.0_dp + 0.5_dp * real(i - 1, dp)
            ra = newton_divided_diff(xa, ya, xq)
            rb = newton_divided_diff(xb, yb, xq)
            call assert_close_dp(ra%value, f_quartic(xq), 1.0e-9_dp)
            call assert_close_dp(rb%value, ra%value, 1.0e-9_dp)
        end do
        if (ra%n /= 5 .or. rb%n /= 6) error stop 'node counts invalid'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
