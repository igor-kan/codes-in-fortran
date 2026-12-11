module m_cks69_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: ksum_res_t
        real(dp) :: total = 0.0_dp
        real(dp) :: comp = 0.0_dp
        integer :: n = 0
    end type ksum_res_t
end module m_cks69_types
