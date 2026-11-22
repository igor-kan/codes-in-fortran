module m_gl3_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: gl3_interval
        real(dp) :: a = -1.0_dp
        real(dp) :: b = 1.0_dp
    end type gl3_interval
end module m_gl3_types
