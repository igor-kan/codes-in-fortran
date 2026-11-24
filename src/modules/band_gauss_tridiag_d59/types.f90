module m_bgauss_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: sym_tridiag_meta
        integer :: order = 3
    end type sym_tridiag_meta
end module m_bgauss_types
