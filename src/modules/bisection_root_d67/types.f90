module m_bi67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bisect_res_t
        real(dp) :: root = 0.0_dp
        real(dp) :: resid = 0.0_dp
        real(dp) :: width = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type bisect_res_t
end module m_bi67_types
