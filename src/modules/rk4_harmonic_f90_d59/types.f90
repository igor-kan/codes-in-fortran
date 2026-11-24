module m_rk4h_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: osc_state
        real(dp) :: x = 1.0_dp
        real(dp) :: v = 0.0_dp
    end type osc_state
end module m_rk4h_types
