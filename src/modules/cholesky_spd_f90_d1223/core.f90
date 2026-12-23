module m_chold_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chold_types
    use m_chold_err
    use m_chold_ifc
    implicit none
contains
pure subroutine cholesky_factor(n, a, l_mat)
        integer, intent(in) :: n
        real(dp), intent(in) :: a(n, n)
        real(dp), intent(out) :: l_mat(n, n)
        integer :: i, j, k
        real(dp) :: s
        l_mat = 0.0_dp
        do i = 1, n
            do j = 1, i
                s = a(i, j)
                do k = 1, j - 1
                    s = s - l_mat(i, k) * l_mat(j, k)
                end do
                if (i == j) then
                    l_mat(i, j) = sqrt(s)
                else
                    l_mat(i, j) = s / l_mat(j, j)
                end if
            end do
        end do
    end subroutine cholesky_factor
end module m_chold_core
