module m_horn24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: poly_eval_t
        real(dp) :: val
        real(dp) :: deriv
    end type poly_eval_t
end module m_horn24_types
