module m_fft62_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: fft_res_t
        complex(dp), allocatable :: spec(:)
        integer :: n = 0
    end type fft_res_t
end module m_fft62_types
