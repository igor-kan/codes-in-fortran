module m_hun68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: heun_res_t
        real(dp) :: y = 0.0_dp
        integer :: steps = 0
        logical :: ok = .false.
    end type heun_res_t
end module m_hun68_types
