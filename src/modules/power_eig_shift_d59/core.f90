module m_eigsh_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_eigsh_types
    use m_eigsh_err
    use m_eigsh_ifc
    implicit none
contains
subroutine sym2_eigs(a11, a12, a22, l1, l2)
        real(dp), intent(in) :: a11, a12, a22
        real(dp), intent(out) :: l1, l2
        real(dp) :: tr, disc
        tr = a11 + a22
        disc = sqrt((a11 - a22)**2 + 4.0_dp * a12 * a12)
        l1 = 0.5_dp * (tr + disc)
        l2 = 0.5_dp * (tr - disc)
    end subroutine sym2_eigs
end module m_eigsh_core
