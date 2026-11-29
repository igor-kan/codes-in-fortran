module m_chol62_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: chol_res_t
        real(dp), allocatable :: lower(:, :)
        real(dp), allocatable :: sol(:)
        logical :: ok = .false.
    end type chol_res_t
end module m_chol62_types
