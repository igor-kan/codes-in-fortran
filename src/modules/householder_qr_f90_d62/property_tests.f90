module m_qr62_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qr62_types
    implicit none
contains
    pure function normal_gap(a, b, coef) result(g)
        real(dp), intent(in) :: a(:, :), b(:), coef(:)
        real(dp) :: g
        g = maxval(abs(matmul(transpose(a), matmul(a, coef) - b)))
    end function normal_gap

    pure function triangle_gap(rmat) result(g)
        real(dp), intent(in) :: rmat(:, :)
        real(dp) :: g
        integer :: i, j
        g = 0.0_dp
        do j = 1, size(rmat, 2)
            do i = j + 1, size(rmat, 1)
                g = max(g, abs(rmat(i, j)))
            end do
        end do
    end function triangle_gap
end module m_qr62_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qr62_types
    use m_qr62_core
    use m_qr62_conc
    use m_qr62_inv
    implicit none
block
        use m_qr62_pt, only: normal_gap, triangle_gap
        real(dp) :: a(4, 2), b(4), b2(4)
        type(qr_ls_t) :: r, r2
        a = reshape([1.0_dp, 1.0_dp, 1.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp], [4, 2])
        b = [1.0_dp, 3.0_dp, 5.0_dp, 7.0_dp]
        r = lstsq_qr(a, b)
        call assert_close_dp(real(r%rank, dp), 2.0_dp, 0.0_dp)
        call assert_close_dp(normal_gap(a, b, r%coef), 0.0_dp, 1.0e-9_dp)
        call assert_close_dp(triangle_gap(r%rmat), 0.0_dp, 1.0e-12_dp)
        b2 = 2.0_dp * b
        r2 = lstsq_qr(a, b2)
        call assert_close_dp(r2%coef(1), 2.0_dp * r%coef(1), 1.0e-10_dp)
        call assert_close_dp(r2%coef(2), 2.0_dp * r%coef(2), 1.0e-10_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
