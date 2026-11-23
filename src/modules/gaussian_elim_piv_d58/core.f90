module m_gepp_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gepp_types
    use m_gepp_err
    use m_gepp_ifc
    implicit none
contains
subroutine gepp_solve(a_in, b_in, x, n)
        integer, intent(in) :: n
        real(dp), intent(in) :: a_in(n, n), b_in(n)
        real(dp), intent(out) :: x(n)
        real(dp) :: a(n, n), b(n), tmp_row(n), t, factor, s
        integer :: i, k, j, piv
        a = a_in; b = b_in
        do k = 1, n - 1
            piv = k
            do i = k + 1, n
                if (abs(a(i, k)) > abs(a(piv, k))) piv = i
            end do
            if (piv /= k) then
                tmp_row = a(k, :); a(k, :) = a(piv, :); a(piv, :) = tmp_row
                t = b(k); b(k) = b(piv); b(piv) = t
            end if
            do i = k + 1, n
                factor = a(i, k) / a(k, k)
                a(i, k:n) = a(i, k:n) - factor * a(k, k:n)
                b(i) = b(i) - factor * b(k)
            end do
        end do
        do i = n, 1, -1
            s = b(i)
            do j = i + 1, n
                s = s - a(i, j) * x(j)
            end do
            x(i) = s / a(i, i)
        end do
    end subroutine gepp_solve
end module m_gepp_core
