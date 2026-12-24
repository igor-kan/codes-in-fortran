module m_hqr24_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: hqr_dims_t
        integer :: rows
        integer :: cols
    end type hqr_dims_t
end module m_hqr24_types
