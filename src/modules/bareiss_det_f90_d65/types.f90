module m_br65_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bareiss_res_t
        integer :: det = 0
        integer :: swaps = 0
    end type bareiss_res_t
end module m_br65_types
