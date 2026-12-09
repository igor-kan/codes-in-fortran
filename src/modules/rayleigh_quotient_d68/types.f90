module m_rqt68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: rayleigh_res_t
        real(dp) :: lambda = 0.0_dp
        real(dp), allocatable :: vec(:)
        integer :: iters = 0
        logical :: ok = .false.
    end type rayleigh_res_t
end module m_rqt68_types
