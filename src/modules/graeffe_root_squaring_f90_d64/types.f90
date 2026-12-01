module m_gr64_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: graeffe_res_t
        real(dp), allocatable :: coeff(:)
        integer :: rounds = 0
    end type graeffe_res_t
end module m_gr64_types
