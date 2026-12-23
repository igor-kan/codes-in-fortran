module m_bisec_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bracket_t
        real(dp) :: lo
        real(dp) :: hi
    end type bracket_t
end module m_bisec_types
