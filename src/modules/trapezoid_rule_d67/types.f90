module m_tz67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: trap_res_t
        real(dp) :: integral = 0.0_dp
        real(dp) :: h = 0.0_dp
        integer :: panels = 0
    end type trap_res_t
end module m_tz67_types
