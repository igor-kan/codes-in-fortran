module m_eigsh_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: eig_pair
        real(dp) :: l1 = 0.0_dp
        real(dp) :: l2 = 0.0_dp
    end type eig_pair
end module m_eigsh_types
