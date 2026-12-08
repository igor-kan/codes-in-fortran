module m_gs67_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: gauss_res_t
        real(dp), allocatable :: x(:)
        real(dp) :: resid = 0.0_dp
        logical :: ok = .false.
    end type gauss_res_t
end module m_gs67_types
