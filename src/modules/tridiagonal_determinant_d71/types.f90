module m_tdd71_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: tridiag_res_t
        real(dp) :: determinant = 0.0_dp
        integer :: n = 0
        logical :: empty = .true.
    end type tridiag_res_t
end module m_tdd71_types
