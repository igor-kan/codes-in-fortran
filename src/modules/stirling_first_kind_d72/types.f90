module m_stf72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: stir1_res_t
        integer :: n = 0
        integer :: k = 0
        integer :: value = 0
    end type stir1_res_t
end module m_stf72_types
