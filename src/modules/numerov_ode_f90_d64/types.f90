module m_nv64_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: numerov_res_t
        real(dp), allocatable :: y(:)
        integer :: n = 0
    end type numerov_res_t
end module m_nv64_types
