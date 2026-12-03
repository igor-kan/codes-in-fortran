module m_cs65_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
real(dp), parameter :: CS_DEFAULT_H = 1.0e-20_dp

    type :: cs_res_t
        real(dp) :: deriv = 0.0_dp
        real(dp) :: step = 0.0_dp
    end type cs_res_t
end module m_cs65_types
