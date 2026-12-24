module m_jacl24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jacl24_types
    use m_jacl24_err
    use m_jacl24_ifc
    implicit none
contains
pure subroutine jacobi_solve(n, a, b, x, max_iter)
        integer, intent(in) :: n, max_iter
        real(dp), intent(in) :: a(n, n), b(n)
        real(dp), intent(out) :: x(n)
        real(dp) :: x_new(n), s
        integer :: it_k, i, j
        x = 0.0_dp
        do it_k = 1, max_iter
            do i = 1, n
                s = b(i)
                do j = 1, n
                    if (j /= i) s = s - a(i, j) * x(j)
                end do
                x_new(i) = s / a(i, i)
            end do
            x = x_new
        end do
    end subroutine jacobi_solve
end module m_jacl24_core
