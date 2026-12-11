module m_ema69_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: ema_res_t
        real(dp) :: last = 0.0_dp
        real(dp) :: alpha = 0.0_dp
        integer :: n = 0
    end type ema_res_t
end module m_ema69_types
