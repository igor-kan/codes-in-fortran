module m_agm72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: agm_res_t
        real(dp) :: value = 0.0_dp
        integer :: iterations = 0
        real(dp) :: residual = 0.0_dp
    end type agm_res_t
end module m_agm72_types
