module m_qmgs_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qmgs_types
    use m_qmgs_err
    use m_qmgs_ifc
    implicit none
contains
pure subroutine mgs_qr(m, n, a, q, r)
        integer, intent(in) :: m, n
        real(dp), intent(in) :: a(m, n)
        real(dp), intent(out) :: q(m, n), r(n, n)
        integer :: i, j
        q = a
        r = 0.0_dp
        do i = 1, n
            r(i, i) = sqrt(dot_product(q(:, i), q(:, i)))
            q(:, i) = q(:, i) / r(i, i)
            do j = i + 1, n
                r(i, j) = dot_product(q(:, i), q(:, j))
                q(:, j) = q(:, j) - r(i, j) * q(:, i)
            end do
        end do
    end subroutine mgs_qr
end module m_qmgs_core
