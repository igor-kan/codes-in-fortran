module m_sor1d_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: sor_params
        real(dp) :: omega = 1.4_dp
        integer :: sweeps = 60
    end type sor_params
end module m_sor1d_types
