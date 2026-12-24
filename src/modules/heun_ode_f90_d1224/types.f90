module m_heun24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: ode_cfg_t
        real(dp) :: k_rate
        real(dp) :: dt
    end type ode_cfg_t
end module m_heun24_types
