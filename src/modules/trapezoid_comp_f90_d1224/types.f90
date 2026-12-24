module m_trap24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: trap_cfg_t
        integer :: steps
        real(dp) :: tol
    end type trap_cfg_t
end module m_trap24_types
