module m_chol62_ut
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
end module m_chol62_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chol62_types
    use m_chol62_core
    use m_chol62_inv
    use m_chol62_val
    implicit none
block
        use m_chol62_ut, only: chol_residual, factor_gap
        real(dp) :: a(3, 3), b(3), bad(2, 2), b2(2)
        type(chol_res_t) :: r
        a = reshape([4.0_dp, 12.0_dp, -16.0_dp, 12.0_dp, 37.0_dp, -43.0_dp, &
            -16.0_dp, -43.0_dp, 98.0_dp], [3, 3])
        b = [1.0_dp, 2.0_dp, 3.0_dp]
        r = cholesky_solve(a, b)
        if (.not. r%ok) error stop 'spd factorisation failed'
        call assert_close_dp(r%lower(1, 1), 2.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%lower(2, 1), 6.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%lower(3, 1), -8.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%lower(2, 2), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%lower(3, 2), 5.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%lower(3, 3), 3.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%lower(1, 2), 0.0_dp, 0.0_dp)
        call assert_close_dp(chol_residual(a, b, r%sol), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(factor_gap(a, r%lower), 0.0_dp, 1.0e-11_dp)
        bad = reshape([1.0_dp, 2.0_dp, 2.0_dp, 1.0_dp], [2, 2])
        b2 = [1.0_dp, 1.0_dp]
        r = cholesky_solve(bad, b2)
        if (r%ok) error stop 'expected indefinite rejection'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
