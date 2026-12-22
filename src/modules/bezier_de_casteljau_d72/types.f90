module m_bez72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bezier_res_t
        real(dp) :: p(2) = 0.0_dp
        real(dp) :: d(2) = 0.0_dp
        integer :: degree = 0
    end type bezier_res_t
end module m_bez72_types
