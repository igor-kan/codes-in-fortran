module m_ja67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: jacobi_res_t
        real(dp), allocatable :: x(:)
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type jacobi_res_t
end module m_ja67_types
