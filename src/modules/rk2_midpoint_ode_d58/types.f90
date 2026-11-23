module m_rk2m_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: rk2_params
        real(dp) :: rate = 1.0_dp
    end type rk2_params
end module m_rk2m_types
