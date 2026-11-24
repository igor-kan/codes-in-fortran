module m_bgauss_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bgauss_types
    use m_bgauss_err
    use m_bgauss_ifc
    implicit none
contains
subroutine ldlt_tridiag(diag, off, rhs, x, n)
        integer, intent(in) :: n
        real(dp), intent(in) :: diag(n), off(n - 1), rhs(n)
        real(dp), intent(out) :: x(n)
        real(dp) :: d(n), l(n - 1), y(n)
        integer :: i
        d(1) = diag(1)
        do i = 2, n
            l(i - 1) = off(i - 1) / d(i - 1)
            d(i) = diag(i) - l(i - 1) * off(i - 1)
        end do
        y(1) = rhs(1)
        do i = 2, n
            y(i) = rhs(i) - l(i - 1) * y(i - 1)
        end do
        x(n) = y(n) / d(n)
        do i = n - 1, 1, -1
            x(i) = y(i) / d(i) - l(i) * x(i + 1)
        end do
    end subroutine ldlt_tridiag
end module m_bgauss_core
