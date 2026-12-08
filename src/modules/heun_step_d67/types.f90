module m_he67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: heun_res_t
        real(dp) :: y = 0.0_dp
        real(dp) :: t = 0.0_dp
        integer :: steps = 0
    end type heun_res_t
end module m_he67_types
