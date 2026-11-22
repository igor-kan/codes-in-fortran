module m_horn_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_horn_types
    use m_horn_err
    use m_horn_ifc
    implicit none
contains
subroutine horner_val_deriv(coeffs, n, x, pval, pder)
        integer, intent(in) :: n
        real(dp), intent(in) :: coeffs(n), x
        real(dp), intent(out) :: pval, pder
        integer :: i
        pval = coeffs(n)
        pder = 0.0_dp
        do i = n - 1, 1, -1
            pder = pder * x + pval
            pval = pval * x + coeffs(i)
        end do
    end subroutine horner_val_deriv
end module m_horn_core
