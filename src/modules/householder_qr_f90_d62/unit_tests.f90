module m_qr62_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qr62_types
    implicit none
contains
    pure function normal_gap(a, b, coef) result(g)
        real(dp), intent(in) :: a(:, :), b(:), coef(:)
        real(dp) :: g
        g = maxval(abs(matmul(transpose(a), matmul(a, coef) - b)))
    end function normal_gap

    pure function fit_error(a, b, coef) result(g)
        real(dp), intent(in) :: a(:, :), b(:), coef(:)
        real(dp) :: g
        g = maxval(abs(matmul(a, coef) - b))
    end function fit_error

    pure function lower_gap(rmat) result(g)
        real(dp), intent(in) :: rmat(:, :)
        real(dp) :: g
        integer :: i, j
        g = 0.0_dp
        do j = 1, size(rmat, 2)
            do i = j + 1, size(rmat, 1)
                g = max(g, abs(rmat(i, j)))
            end do
        end do
    end function lower_gap
end module m_qr62_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qr62_types
    use m_qr62_core
    use m_qr62_inv
    use m_qr62_val
    implicit none
block
        use m_qr62_ut, only: normal_gap, fit_error, lower_gap
        real(dp) :: a(3, 2), b(3), b2(3)
        type(qr_ls_t) :: r
        a = reshape([1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 1.0_dp], [3, 2])
        b = [1.0_dp, 2.0_dp, 3.0_dp]
        r = lstsq_qr(a, b)
        call assert_close_dp(r%coef(1), 1.0_dp, 1.0e-11_dp)
        call assert_close_dp(r%coef(2), 2.0_dp, 1.0e-11_dp)
        call assert_close_dp(real(r%rank, dp), 2.0_dp, 0.0_dp)
        call assert_close_dp(fit_error(a, b, r%coef), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(normal_gap(a, b, r%coef), 0.0_dp, 1.0e-10_dp)
        call assert_close_dp(lower_gap(r%rmat), 0.0_dp, 1.0e-12_dp)
        b2 = [3.0_dp, -2.0_dp, 1.0_dp]
        r = lstsq_qr(a, b2)
        call assert_close_dp(r%coef(1), 3.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%coef(2), -2.0_dp, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
