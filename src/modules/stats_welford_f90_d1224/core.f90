module m_welf24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_welf24_types
    use m_welf24_err
    use m_welf24_ifc
    implicit none
contains
pure subroutine welford_stats(n, x, mu, svar)
        integer, intent(in) :: n
        real(dp), intent(in) :: x(n)
        real(dp), intent(out) :: mu, svar
        real(dp) :: m2, d1, d2
        integer :: i
        mu = 0.0_dp; m2 = 0.0_dp
        do i = 1, n
            d1 = x(i) - mu
            mu = mu + d1 / dble(i)
            d2 = x(i) - mu
            m2 = m2 + d1 * d2
        end do
        svar = m2 / dble(max(n - 1, 1))
    end subroutine welford_stats
end module m_welf24_core
