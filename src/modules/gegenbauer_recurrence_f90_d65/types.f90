module m_gc65_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: gegen_res_t
        real(dp) :: value = 0.0_dp
        integer :: degree = 0
    end type gegen_res_t
end module m_gc65_types
