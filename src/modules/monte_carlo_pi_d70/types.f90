module m_mc70_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
integer, parameter :: i8 = selected_int_kind(18)
    type :: pi_mc_res_t
        real(dp) :: estimate = 0.0_dp
        integer :: hits = 0
        integer :: samples = 0
    end type pi_mc_res_t
end module m_mc70_types
