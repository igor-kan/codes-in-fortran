module m_dkr_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
integer, parameter :: DKR_MAX_DEG = 24

    type :: dkr_res_t
        integer :: degree = 0
        complex(dp) :: roots(DKR_MAX_DEG) = (0.0_dp, 0.0_dp)
        real(dp) :: residual = 0.0_dp
        integer :: iters = 0
    end type dkr_res_t
end module m_dkr_types
