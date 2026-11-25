module m_tdma_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: tdma_cfg_t
        integer :: n
        real(dp) :: res_tol
    end type tdma_cfg_t
end module m_tdma_types
