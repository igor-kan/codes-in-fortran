module m_hct68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: hermite_res_t
        real(dp) :: value = 0.0_dp
        integer :: degree = 3
    end type hermite_res_t
end module m_hct68_types
