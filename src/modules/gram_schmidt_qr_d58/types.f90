module m_gsqr_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: qr_shape
        integer :: rows = 3
        integer :: cols = 2
    end type qr_shape
end module m_gsqr_types
