module m_jacit_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jacit_types
    use m_jacit_err
    use m_jacit_ifc
    implicit none
contains
subroutine jacobi_solve(a, b, x, n, sweeps)
        integer, intent(in) :: n, sweeps
        real(dp), intent(in) :: a(n, n), b(n)
        real(dp), intent(out) :: x(n)
        real(dp) :: x_new(n), s
        integer :: it, i, j
        x = 0.0_dp
        do it = 1, sweeps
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
end module m_jacit_core
