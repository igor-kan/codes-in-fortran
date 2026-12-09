module m_mid68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: midpoint_res_t
        real(dp) :: integral = 0.0_dp
        real(dp) :: h = 0.0_dp
        integer :: panels = 0
    end type midpoint_res_t
end module m_mid68_types
