module m_lev63_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lev63_types
    implicit none
contains
    pure function lev_resid(r, x, y) result(g)
        real(dp), intent(in) :: r(:), x(:), y(:)
        real(dp) :: g, s
        integer :: i, j, n
        n = size(x)
        g = 0.0_dp
        do i = 1, n
            s = 0.0_dp
            do j = 1, n
                s = s + r(abs(i - j) + 1) * x(j)
            end do
            g = max(g, abs(s - y(i)))
        end do
    end function lev_resid
end module m_lev63_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lev63_types
    use m_lev63_core
    use m_lev63_inv
    use m_lev63_val
    implicit none
block
        use m_lev63_ut, only: lev_resid
        real(dp) :: r3(3), x3(3), b3(3)
        real(dp) :: r1(1), b1(1)
        type(lev_res_t) :: res
        integer :: i, j
        r1 = [5.0_dp]
        b1 = [10.0_dp]
        res = levinson_solve(r1, b1)
        call assert_close_dp(res%x(1), 2.0_dp, 1.0e-13_dp)
        r3 = [4.0_dp, 1.0_dp, 0.5_dp]
        x3 = [1.0_dp, -2.0_dp, 3.0_dp]
        do i = 1, 3
            b3(i) = 0.0_dp
            do j = 1, 3
                b3(i) = b3(i) + r3(abs(i - j) + 1) * x3(j)
            end do
        end do
        res = levinson_solve(r3, b3)
        call assert_close_dp(maxval(abs(res%x - x3)), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(lev_resid(r3, res%x, b3), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(res%resid, 0.0_dp, 1.0e-11_dp)
        r3 = [2.0_dp, 1.0_dp, 0.0_dp]
        b3 = [3.0_dp, 3.0_dp, 1.0_dp]
        res = levinson_solve(r3, b3)
        call assert_close_dp(lev_resid(r3, res%x, b3), 0.0_dp, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
