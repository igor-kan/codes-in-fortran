module m_lsq63_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lsqr_res_t
        real(dp), allocatable :: x(:)
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
    end type lsqr_res_t
end module m_lsq63_types
