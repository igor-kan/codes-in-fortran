module m_vdc70_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: vdc_res_t
        real(dp), allocatable :: values(:)
        integer :: base = 2
        integer :: n = 0
    end type vdc_res_t
end module m_vdc70_types
