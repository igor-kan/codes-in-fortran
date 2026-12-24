module m_welf24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: welford_t
        integer :: n
        real(dp) :: mu
        real(dp) :: var
    end type welford_t
end module m_welf24_types
