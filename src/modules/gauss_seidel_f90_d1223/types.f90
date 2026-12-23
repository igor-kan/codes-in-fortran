module m_gseid_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: gs_cfg_t
        integer :: max_iter
        real(dp) :: tol
    end type gs_cfg_t
end module m_gseid_types
