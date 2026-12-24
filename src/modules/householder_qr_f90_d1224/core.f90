module m_hqr24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hqr24_types
    use m_hqr24_err
    use m_hqr24_ifc
    implicit none
contains
pure subroutine hh_qr(m, n, a, q, r)
        integer, intent(in) :: m, n
        real(dp), intent(in) :: a(m, n)
        real(dp), intent(out) :: q(m, m), r(m, n)
        real(dp) :: v(m), nv, sgn, fac
        integer :: k, i, j
        r = a; q = 0.0_dp
        do i = 1, m; q(i, i) = 1.0_dp; end do
        do k = 1, min(m - 1, n)
            v = 0.0_dp
            v(k:m) = r(k:m, k)
            sgn = merge(1.0_dp, -1.0_dp, v(k) >= 0.0_dp)
            v(k) = v(k) + sgn * sqrt(dot_product(v(k:m), v(k:m)))
            nv = sqrt(dot_product(v(k:m), v(k:m)))
            if (nv < 1.0e-15_dp) cycle
            v(k:m) = v(k:m) / nv
            do j = k, n
                fac = 2.0_dp * dot_product(v(k:m), r(k:m, j))
                r(k:m, j) = r(k:m, j) - fac * v(k:m)
            end do
            do i = 1, m
                fac = 2.0_dp * dot_product(q(i, k:m), v(k:m))
                q(i, k:m) = q(i, k:m) - fac * v(k:m)
            end do
        end do
    end subroutine hh_qr
end module m_hqr24_core
