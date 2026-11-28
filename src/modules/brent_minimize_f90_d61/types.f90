module m_bmin_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bmin_res_t
        real(dp) :: x = 0.0_dp
        real(dp) :: fx = 0.0_dp
        integer :: iters = 0
    end type bmin_res_t
end module m_bmin_types
