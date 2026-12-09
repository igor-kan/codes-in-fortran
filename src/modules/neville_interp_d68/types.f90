module m_nvl68_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: neville_res_t
        real(dp) :: value = 0.0_dp
        integer :: nodes = 0
    end type neville_res_t
end module m_nvl68_types
