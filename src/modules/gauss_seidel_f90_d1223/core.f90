module m_gseid_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gseid_types
    use m_gseid_err
    use m_gseid_ifc
    implicit none
contains
pure subroutine gauss_seidel_solve(n, a, b, x, max_iter)
        integer, intent(in) :: n, max_iter
        real(dp), intent(in) :: a(n, n), b(n)
        real(dp), intent(out) :: x(n)
        integer :: it_k, i, j
        real(dp) :: s
        x = 0.0_dp
        do it_k = 1, max_iter
            do i = 1, n
                s = b(i)
                do j = 1, n
                    if (j /= i) s = s - a(i, j) * x(j)
                end do
                x(i) = s / a(i, i)
            end do
        end do
    end subroutine gauss_seidel_solve
end module m_gseid_core
