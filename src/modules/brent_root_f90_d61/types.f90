module m_brent_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: brent_res_t
        real(dp) :: root = 0.0_dp
        real(dp) :: fval = 0.0_dp
        integer :: iters = 0
    end type brent_res_t
end module m_brent_types
