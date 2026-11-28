module m_ndd_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
integer, parameter :: NDD_MAX_NODES = 32

    type :: ndd_res_t
        integer :: n = 0
        real(dp) :: coef(NDD_MAX_NODES) = 0.0_dp
        real(dp) :: value = 0.0_dp
    end type ndd_res_t
end module m_ndd_types
