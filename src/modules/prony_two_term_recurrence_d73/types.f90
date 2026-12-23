module m_pr7_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: prony_res_t
        real(dp) :: a1 = 0.0_dp
        real(dp) :: a2 = 0.0_dp
        real(dp) :: next_val = 0.0_dp
        real(dp) :: residual = 0.0_dp
        logical :: ok = .false.
    end type prony_res_t
end module m_pr7_types
