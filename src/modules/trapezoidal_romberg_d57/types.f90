module m_romb_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: romb_grid
        integer :: levels = 4
    end type romb_grid
end module m_romb_types
