module m_girk_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: rk_stat_t
        real(dp) :: y = 0.0_dp
        integer :: steps = 0
    end type rk_stat_t
end module m_girk_types
