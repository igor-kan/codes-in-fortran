module m_bm65_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bm_res_t
        integer, allocatable :: conn(:)
        integer :: lfsr_len = 0
        integer :: n = 0
    end type bm_res_t
end module m_bm65_types
