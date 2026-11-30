module m_lsq63_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lsq63_types
    implicit none
contains
    pure function lsqr_resid(a, b, res) result(r)
        real(dp), intent(in) :: a(:, :), b(:)
        type(lsqr_res_t), intent(in) :: res
        real(dp) :: r
        r = maxval(abs(matmul(a, res%x) - b))
    end function lsqr_resid

    pure function normal_gap(a, b, res) result(g)
        real(dp), intent(in) :: a(:, :), b(:)
        type(lsqr_res_t), intent(in) :: res
        real(dp) :: g
        g = maxval(abs(matmul(transpose(a), matmul(a, res%x) - b)))
    end function normal_gap
end module m_lsq63_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lsq63_types
    use m_lsq63_core
    use m_lsq63_inv
    use m_lsq63_val
    implicit none
block
        use m_lsq63_ut, only: lsqr_resid, normal_gap
        real(dp) :: a(3, 2), b(3), a2(2, 1), b2(2), bz(3)
        type(lsqr_res_t) :: r
        a = reshape([1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 1.0_dp], [3, 2])
        b = [1.0_dp, 2.0_dp, 3.0_dp]
        r = lsqr_solve(a, b, 1.0e-13_dp, 60)
        call assert_close_dp(r%x(1), 1.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%x(2), 2.0_dp, 1.0e-9_dp)
        call assert_close_dp(lsqr_resid(a, b, r), 0.0_dp, 1.0e-8_dp)
        call assert_close_dp(normal_gap(a, b, r), 0.0_dp, 1.0e-9_dp)
        a2 = reshape([1.0_dp, 1.0_dp], [2, 1])
        b2 = [1.0_dp, 2.0_dp]
        r = lsqr_solve(a2, b2, 1.0e-14_dp, 60)
        call assert_close_dp(r%x(1), 1.5_dp, 1.0e-10_dp)
        call assert_close_dp(normal_gap(a2, b2, r), 0.0_dp, 1.0e-9_dp)
        bz = 0.0_dp
        r = lsqr_solve(a, bz, 1.0e-12_dp, 20)
        call assert_close_dp(maxval(abs(r%x)), 0.0_dp, 1.0e-14_dp)
        if (r%iters /= 0) error stop 'zero rhs should not iterate'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
