module m_ols69_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: ols_res_t
        real(dp) :: slope = 0.0_dp
        real(dp) :: intercept = 0.0_dp
        integer :: n = 0
        logical :: ok = .false.
    end type ols_res_t
end module m_ols69_types
