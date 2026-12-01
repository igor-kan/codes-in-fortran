module m_gs64_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
real(dp), parameter :: GOLDEN_RATIO_RECIP = 0.61803398874989484820_dp

    type :: golden_res_t
        real(dp) :: xmin = 0.0_dp
        real(dp) :: fmin = 0.0_dp
        integer :: iters = 0
    end type golden_res_t
end module m_gs64_types
