module m_pwr62_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: eig_res_t
        real(dp) :: lambda = 0.0_dp
        real(dp), allocatable :: vec(:)
        integer :: iters = 0
    end type eig_res_t
end module m_pwr62_types
