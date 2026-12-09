module m_rmb68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: romberg_res_t
        real(dp) :: integral = 0.0_dp
        integer :: levels = 0
        logical :: ok = .false.
    end type romberg_res_t
end module m_rmb68_types
