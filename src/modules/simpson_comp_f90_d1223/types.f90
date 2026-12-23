module m_simps_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: quad_cfg_t
        integer :: panels
        real(dp) :: h
    end type quad_cfg_t
end module m_simps_types
