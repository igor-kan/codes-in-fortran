module m_ludcp_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: lu_info_t
        integer :: dim
        integer :: swaps
    end type lu_info_t
end module m_ludcp_types
