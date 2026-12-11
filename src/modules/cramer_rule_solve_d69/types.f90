module m_crs69_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: cramer_res_t
        real(dp) :: x(3) = 0.0_dp
        real(dp) :: det = 0.0_dp
        logical :: ok = .false.
    end type cramer_res_t
end module m_crs69_types
