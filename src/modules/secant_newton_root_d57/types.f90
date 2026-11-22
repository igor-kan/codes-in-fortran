module m_nroot_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: root_params
        integer :: max_iter = 32
    end type root_params
end module m_nroot_types
