module m_jacl24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: jac_cfg_t
        integer :: max_iter
        real(dp) :: eps
    end type jac_cfg_t
end module m_jacl24_types
