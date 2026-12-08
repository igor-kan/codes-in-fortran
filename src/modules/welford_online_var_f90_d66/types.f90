module m_wf66_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: welford_t
        real(dp) :: mean = 0.0_dp
        real(dp) :: m2 = 0.0_dp
        real(dp) :: variance = 0.0_dp
        integer :: n = 0
    end type welford_t
end module m_wf66_types
