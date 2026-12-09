module m_iqi68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: iqi_res_t
        real(dp) :: root = 0.0_dp
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type iqi_res_t
end module m_iqi68_types
