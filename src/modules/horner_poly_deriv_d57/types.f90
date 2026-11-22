module m_horn_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: poly_val_deriv
        real(dp) :: val = 0.0_dp
        real(dp) :: deriv = 0.0_dp
    end type poly_val_deriv
end module m_horn_types
