module m_lag24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lag24_types
    use m_lag24_err
    use m_lag24_ifc
    implicit none
contains
pure function lagrange_at(n, xs, ys, xq) result(ans)
        integer, intent(in) :: n
        real(dp), intent(in) :: xs(n), ys(n), xq
        real(dp) :: w(n), num, den, t, ans
        integer :: i, j
        do i = 1, n
            if (abs(xq - xs(i)) < 1.0e-14_dp) then
                ans = ys(i); return
            end if
            w(i) = 1.0_dp
            do j = 1, n
                if (j /= i) w(i) = w(i) / (xs(i) - xs(j))
            end do
        end do
        num = 0.0_dp; den = 0.0_dp
        do i = 1, n
            t = w(i) / (xq - xs(i))
            num = num + t * ys(i); den = den + t
        end do
        ans = num / den
    end function lagrange_at
end module m_lag24_core
