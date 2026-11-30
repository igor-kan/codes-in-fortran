module m_hun63_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: hung_res_t
        integer, allocatable :: assign(:)
        real(dp) :: cost = 0.0_dp
        integer :: matched = 0
    end type hung_res_t
end module m_hun63_types
