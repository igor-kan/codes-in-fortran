module m_chebf_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: cheb_eval_meta
        integer :: deg = 4
    end type cheb_eval_meta
end module m_chebf_types
