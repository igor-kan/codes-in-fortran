module m_gfr72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: gf2_rank_res_t
        integer :: rank = 0
        integer :: rows = 0
        integer :: cols = 0
    end type gf2_rank_res_t
end module m_gfr72_types
