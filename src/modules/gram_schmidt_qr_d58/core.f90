module m_gsqr_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gsqr_types
    use m_gsqr_err
    use m_gsqr_ifc
    implicit none
contains
subroutine mgs_qr_3x2(a, q, r)
        real(dp), intent(in) :: a(3, 2)
        real(dp), intent(out) :: q(3, 2), r(2, 2)
        real(dp) :: n1, n2
        r = 0.0_dp
        q = a
        n1 = sqrt(sum(q(:, 1) * q(:, 1)))
        r(1, 1) = n1
        q(:, 1) = q(:, 1) / n1
        r(1, 2) = dot_product(q(:, 1), q(:, 2))
        q(:, 2) = q(:, 2) - r(1, 2) * q(:, 1)
        n2 = sqrt(sum(q(:, 2) * q(:, 2)))
        r(2, 2) = n2
        q(:, 2) = q(:, 2) / n2
    end subroutine mgs_qr_3x2
end module m_gsqr_core
