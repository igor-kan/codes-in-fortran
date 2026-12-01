module m_wh64_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: fwht_res_t
        real(dp), allocatable :: data(:)
        integer :: n = 0
    end type fwht_res_t
end module m_wh64_types
