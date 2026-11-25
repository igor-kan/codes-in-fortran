module m_qmgs_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: qr_norm_t
        integer :: rows
        integer :: cols
    end type qr_norm_t
end module m_qmgs_types
