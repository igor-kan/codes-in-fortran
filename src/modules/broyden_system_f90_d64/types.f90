module m_br64_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: broyden_res_t
        real(dp) :: x(2) = 0.0_dp
        real(dp) :: resid = 0.0_dp
        integer :: iters = 0
    end type broyden_res_t
end module m_br64_types
