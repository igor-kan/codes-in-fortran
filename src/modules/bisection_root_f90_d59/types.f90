module m_bisect_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bracket_spec
        real(dp) :: lo = 0.0_dp
        real(dp) :: hi = 10.0_dp
    end type bracket_spec
end module m_bisect_types
