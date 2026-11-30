module m_sg63_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: sg_res_t
        real(dp), allocatable :: coef(:)
        real(dp), allocatable :: smoothed(:)
    end type sg_res_t
end module m_sg63_types
