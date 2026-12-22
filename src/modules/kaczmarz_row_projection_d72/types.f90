module m_kcz72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: kacz_res_t
        real(dp) :: x(4) = 0.0_dp
        integer :: sweeps = 0
        real(dp) :: residual = 0.0_dp
    end type kacz_res_t
end module m_kcz72_types
