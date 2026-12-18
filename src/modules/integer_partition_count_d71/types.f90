module m_ipc71_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: partition_res_t
        integer :: parts = 0
        integer :: n = 0
    end type partition_res_t
end module m_ipc71_types
