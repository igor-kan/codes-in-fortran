module m_se67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: secant_res_t
        real(dp) :: root = 0.0_dp
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type secant_res_t
end module m_se67_types
