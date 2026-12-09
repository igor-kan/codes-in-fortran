module m_thm68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: thomas_res_t
        real(dp), allocatable :: x(:)
        real(dp) :: resid = 0.0_dp
        logical :: ok = .false.
    end type thomas_res_t
end module m_thm68_types
