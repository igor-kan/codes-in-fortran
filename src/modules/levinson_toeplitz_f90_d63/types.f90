module m_lev63_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lev_res_t
        real(dp), allocatable :: x(:)
        real(dp) :: resid = 0.0_dp
    end type lev_res_t
end module m_lev63_types
