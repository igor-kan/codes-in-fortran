module m_doolu_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_doolu_types
    use m_doolu_err
    use m_doolu_ifc
    implicit none
contains
subroutine lu_solve(a, b, x, n)
        integer, intent(in) :: n
        real(dp), intent(in) :: a(n, n), b(n)
        real(dp), intent(out) :: x(n)
        real(dp) :: lmat(n, n), umat(n, n), y(n), s
        integer :: i, j, k
        lmat = 0.0_dp; umat = 0.0_dp
        do i = 1, n
            lmat(i, i) = 1.0_dp
            do j = i, n
                s = 0.0_dp
                do k = 1, i - 1
                    s = s + lmat(i, k) * umat(k, j)
                end do
                umat(i, j) = a(i, j) - s
            end do
            do j = i + 1, n
                s = 0.0_dp
                do k = 1, i - 1
                    s = s + lmat(j, k) * umat(k, i)
                end do
                lmat(j, i) = (a(j, i) - s) / umat(i, i)
            end do
        end do
        do i = 1, n
            s = b(i)
            do k = 1, i - 1
                s = s - lmat(i, k) * y(k)
            end do
            y(i) = s
        end do
        do i = n, 1, -1
            s = y(i)
            do k = i + 1, n
                s = s - umat(i, k) * x(k)
            end do
            x(i) = s / umat(i, i)
        end do
    end subroutine lu_solve
end module m_doolu_core
