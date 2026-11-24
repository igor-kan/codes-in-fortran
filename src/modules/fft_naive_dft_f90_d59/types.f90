module m_dftf_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: dft_meta
        integer :: n = 4
    end type dft_meta
end module m_dftf_types
