module m_vd66_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: vander_res_t
        real(dp), allocatable :: c(:)
        real(dp) :: resid = 0.0_dp
        integer :: n = 0
    end type vander_res_t
end module m_vd66_types
