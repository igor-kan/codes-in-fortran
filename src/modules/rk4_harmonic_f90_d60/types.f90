module m_rk4_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: osc_state_t
        real(dp) :: x
        real(dp) :: v
    end type osc_state_t
end module m_rk4_types
