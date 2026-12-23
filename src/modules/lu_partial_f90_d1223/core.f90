module m_ludcp_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ludcp_types
    use m_ludcp_err
    use m_ludcp_ifc
    implicit none
contains
subroutine lu_solve(n, a_in, b_in, x)
        integer, intent(in) :: n
        real(dp), intent(in) :: a_in(n, n), b_in(n)
        real(dp), intent(out) :: x(n)
        real(dp) :: a(n, n), b(n), row_tmp(n), bt, fac, s
        integer :: i, j, k, piv
        a = a_in; b = b_in
        do k = 1, n - 1
            piv = k
            do i = k + 1, n
                if (abs(a(i, k)) > abs(a(piv, k))) piv = i
            end do
            if (piv /= k) then
                row_tmp = a(k, :); a(k, :) = a(piv, :); a(piv, :) = row_tmp
                bt = b(k); b(k) = b(piv); b(piv) = bt
            end if
            do i = k + 1, n
                fac = a(i, k) / a(k, k)
                a(i, k:n) = a(i, k:n) - fac * a(k, k:n)
                b(i) = b(i) - fac * b(k)
            end do
        end do
        do i = n, 1, -1
            s = b(i)
            do j = i + 1, n
                s = s - a(i, j) * x(j)
            end do
            x(i) = s / a(i, i)
        end do
    end subroutine lu_solve
end module m_ludcp_core
