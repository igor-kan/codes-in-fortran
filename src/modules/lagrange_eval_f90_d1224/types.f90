module m_lag24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lag_cfg_t
        integer :: nodes
        real(dp) :: tol
    end type lag_cfg_t
end module m_lag24_types
