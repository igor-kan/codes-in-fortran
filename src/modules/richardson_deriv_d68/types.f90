module m_rch68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: richardson_res_t
        real(dp) :: deriv = 0.0_dp
        real(dp) :: error_est = 0.0_dp
        integer :: levels = 0
    end type richardson_res_t
end module m_rch68_types
