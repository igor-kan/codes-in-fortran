module m_romb_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_romb_types
    use m_romb_err
    use m_romb_ifc
    implicit none
contains
function romberg_exp01(a, b, levels) result(ans)
        real(dp), intent(in) :: a, b
        integer, intent(in) :: levels
        real(dp) :: r(levels, levels), h, s, x, ans
        integer :: i, k, n_int, j
        h = b - a
        r(1, 1) = 0.5_dp * h * (exp(a) + exp(b))
        n_int = 1
        do i = 2, levels
            h = h * 0.5_dp
            s = 0.0_dp
            do k = 1, n_int
                x = a + real(2*k - 1, dp) * h
                s = s + exp(x)
            end do
            r(i, 1) = 0.5_dp * r(i - 1, 1) + h * s
            n_int = n_int * 2
            do j = 2, i
                r(i, j) = r(i, j - 1) + (r(i, j - 1) - r(i - 1, j - 1)) / (4.0_dp**(j - 1) - 1.0_dp)
            end do
        end do
        ans = r(levels, levels)
    end function romberg_exp01
end module m_romb_core
