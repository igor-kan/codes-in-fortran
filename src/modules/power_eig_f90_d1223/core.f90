module m_pwreig_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwreig_types
    use m_pwreig_err
    use m_pwreig_ifc
    implicit none
contains
pure subroutine power_dom_eig(n, a, max_it, lam, v)
        integer, intent(in) :: n, max_it
        real(dp), intent(in) :: a(n, n)
        real(dp), intent(out) :: lam, v(n)
        real(dp) :: w(n), nrm
        integer :: k
        v = 1.0_dp / sqrt(dble(n))
        lam = 0.0_dp
        do k = 1, max_it
            w = matmul(a, v)
            lam = dot_product(v, w)
            nrm = sqrt(dot_product(w, w))
            v = w / nrm
        end do
    end subroutine power_dom_eig
end module m_pwreig_core
