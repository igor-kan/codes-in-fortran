module m_mpw71_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: mat2_t
        real(dp) :: a(2, 2) = 0.0_dp
    end type mat2_t
end module m_mpw71_types
