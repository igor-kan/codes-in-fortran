module m_sm7_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: sm_res_t
        real(dp) :: inv(3, 3) = 0.0_dp
        logical :: ok = .false.
        real(dp) :: residual = 0.0_dp
    end type sm_res_t
end module m_sm7_types
