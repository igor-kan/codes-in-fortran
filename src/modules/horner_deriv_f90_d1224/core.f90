module m_horn24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_horn24_types
    use m_horn24_err
    use m_horn24_ifc
    implicit none
contains
pure subroutine horner_vd(n, c, x, pval, pder)
        integer, intent(in) :: n
        real(dp), intent(in) :: c(n), x
        real(dp), intent(out) :: pval, pder
        integer :: i
        pval = 0.0_dp; pder = 0.0_dp
        do i = 1, n
            pder = pder * x + pval
            pval = pval * x + c(i)
        end do
    end subroutine horner_vd
end module m_horn24_core
