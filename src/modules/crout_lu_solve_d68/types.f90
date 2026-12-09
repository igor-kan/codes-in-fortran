module m_crt68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: crout_res_t
        real(dp), allocatable :: x(:)
        real(dp) :: resid = 0.0_dp
        logical :: ok = .false.
    end type crout_res_t
end module m_crt68_types
