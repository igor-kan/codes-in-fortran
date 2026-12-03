module m_bs65_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bairstow_res_t
        real(dp) :: u = 0.0_dp
        real(dp) :: v = 0.0_dp
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type bairstow_res_t
end module m_bs65_types
