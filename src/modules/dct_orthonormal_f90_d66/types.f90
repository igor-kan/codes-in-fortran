module m_dc66_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: dct_res_t
        real(dp), allocatable :: coeffs(:)
        real(dp) :: energy = 0.0_dp
    end type dct_res_t
end module m_dc66_types
