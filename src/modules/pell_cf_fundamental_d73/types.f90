module m_sp7_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: pell_res_t
        integer :: d = 0
        integer :: steps = 0
        integer :: x = 0
        integer :: y = 0
    end type pell_res_t
end module m_sp7_types
