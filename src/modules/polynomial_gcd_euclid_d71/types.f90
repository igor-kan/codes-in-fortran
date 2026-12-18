module m_pge71_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: poly_res_t
        real(dp) :: c(0:12) = 0.0_dp
        integer :: deg = -1
    end type poly_res_t
end module m_pge71_types
