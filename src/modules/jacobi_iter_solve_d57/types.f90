module m_jacit_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: jacobi_ctrl
        integer :: sweeps = 60
    end type jacobi_ctrl
end module m_jacit_types
