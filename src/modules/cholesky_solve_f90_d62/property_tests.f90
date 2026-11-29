module m_chol62_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chol62_types
    implicit none
contains
    pure function chol_residual(a, b, x) result(g)
        real(dp), intent(in) :: a(:, :), b(:), x(:)
        real(dp) :: g
        g = maxval(abs(matmul(a, x) - b))
    end function chol_residual

    pure function factor_gap(a, l) result(g)
        real(dp), intent(in) :: a(:, :), l(:, :)
        real(dp) :: g
        g = maxval(abs(matmul(l, transpose(l)) - a))
    end function factor_gap
end module m_chol62_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chol62_types
    use m_chol62_core
    use m_chol62_conc
    use m_chol62_inv
    implicit none
block
        use m_chol62_pt, only: chol_residual, factor_gap
        real(dp) :: m(3, 3), a(3, 3), b(3), b2(3)
        type(chol_res_t) :: r, r2
        integer :: i
        m = reshape([1.0_dp, 2.0_dp, 0.0_dp, -1.0_dp, 1.0_dp, 0.5_dp, &
            0.5_dp, 0.0_dp, 2.0_dp], [3, 3])
        a = matmul(transpose(m), m)
        do i = 1, 3
            a(i, i) = a(i, i) + real(2 + i, dp)
        end do
        b = [1.0_dp, -2.0_dp, 0.5_dp]
        r = cholesky_solve(a, b)
        if (.not. r%ok) error stop 'spd construction failed'
        call assert_close_dp(factor_gap(a, r%lower), 0.0_dp, 1.0e-10_dp)
        call assert_close_dp(chol_residual(a, b, r%sol), 0.0_dp, 1.0e-10_dp)
        b2 = 3.0_dp * b
        r2 = cholesky_solve(a, b2)
        call assert_close_dp(maxval(abs(r2%sol - 3.0_dp * r%sol)), 0.0_dp, 1.0e-10_dp)
        call assert_close_dp(sum(r%sol * b), dot_product(b, r%sol), 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
