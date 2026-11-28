module m_pchip_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: pchip_desc_t
        integer :: n = 0
        real(dp) :: knots(32) = 0.0_dp
        real(dp) :: vals(32) = 0.0_dp
    end type pchip_desc_t
end module m_pchip_types
