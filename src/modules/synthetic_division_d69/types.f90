module m_syn69_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: synth_res_t
        real(dp), allocatable :: quotient(:)
        real(dp) :: remainder = 0.0_dp
        integer :: degree = 0
    end type synth_res_t
end module m_syn69_types
