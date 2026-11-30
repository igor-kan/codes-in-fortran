module m_lev63_pt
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
end module m_lev63_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lev63_types
    use m_lev63_core
    use m_lev63_conc
    use m_lev63_inv
    implicit none
block
        use m_lev63_pt, only: lev_resid
        real(dp), allocatable :: r(:), xt(:), b(:)
        type(lev_res_t) :: res
        integer :: n, i, j
        do n = 2, 6
            allocate(r(n), xt(n), b(n))
            r(1) = 5.0_dp
            do i = 2, n
                r(i) = 0.4_dp**(i - 1)
            end do
            do i = 1, n
                xt(i) = real(i, dp) - 1.5_dp
            end do
            do i = 1, n
                b(i) = 0.0_dp
                do j = 1, n
                    b(i) = b(i) + r(abs(i - j) + 1) * xt(j)
                end do
            end do
            res = levinson_solve(r, b)
            call assert_close_dp(maxval(abs(res%x - xt)), 0.0_dp, 1.0e-9_dp)
            call assert_close_dp(lev_resid(r, res%x, b), 0.0_dp, 1.0e-9_dp)
            deallocate(r, xt, b)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
