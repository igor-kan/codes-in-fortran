module m_lmexp_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lm_fit_t
        real(dp) :: a = 0.0_dp
        real(dp) :: b = 0.0_dp
        real(dp) :: sse = 0.0_dp
        integer :: iters = 0
    end type lm_fit_t
end module m_lmexp_types
