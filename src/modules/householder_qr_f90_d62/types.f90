module m_qr62_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: qr_ls_t
        real(dp), allocatable :: coef(:)
        real(dp), allocatable :: rmat(:, :)
        integer :: rank = 0
    end type qr_ls_t
end module m_qr62_types
