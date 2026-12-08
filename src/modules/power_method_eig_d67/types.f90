module m_pw67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: power_res_t
        real(dp), allocatable :: v(:)
        real(dp) :: lambda = 0.0_dp
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type power_res_t
end module m_pw67_types
