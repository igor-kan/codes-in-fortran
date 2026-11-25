module m_romb_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: romb_grid_t
        integer :: max_k
        real(dp) :: val
    end type romb_grid_t
end module m_romb_types
