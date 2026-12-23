module m_js7_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: jacobi_res_t
        integer :: a = 0
        integer :: n = 0
        integer :: value = 0
    end type jacobi_res_t
end module m_js7_types
