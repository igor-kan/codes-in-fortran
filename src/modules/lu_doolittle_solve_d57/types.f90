module m_doolu_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lu_system_meta
        integer :: dim = 3
    end type lu_system_meta
end module m_doolu_types
