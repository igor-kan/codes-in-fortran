module m_nr24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: nr_cfg_t
        integer :: max_iter
        real(dp) :: tol
    end type nr_cfg_t
end module m_nr24_types
