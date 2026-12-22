module m_prk72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: pr_res_t
        real(dp) :: ranks(6) = 0.0_dp
        integer :: n = 0
        integer :: iterations = 0
        real(dp) :: residual = 0.0_dp
    end type pr_res_t
end module m_prk72_types
