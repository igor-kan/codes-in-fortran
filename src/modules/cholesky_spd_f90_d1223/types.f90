module m_chold_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: chol_cfg_t
        integer :: dim
        real(dp) :: diag_min
    end type chol_cfg_t
end module m_chold_types
