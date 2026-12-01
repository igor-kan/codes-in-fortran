module m_we64_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: wynn_res_t
        real(dp) :: value = 0.0_dp
        integer :: order = 0
    end type wynn_res_t
end module m_we64_types
