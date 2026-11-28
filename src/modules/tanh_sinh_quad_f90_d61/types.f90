module m_tsq_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: quad_res_t
        real(dp) :: val = 0.0_dp
        integer :: level = 0
    end type quad_res_t
end module m_tsq_types
