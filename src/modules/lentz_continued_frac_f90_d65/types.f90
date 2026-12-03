module m_lc65_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lentz_res_t
        real(dp) :: value = 0.0_dp
        real(dp) :: delta = 0.0_dp
        integer :: iters = 0
        logical :: converged = .false.
    end type lentz_res_t
end module m_lc65_types
