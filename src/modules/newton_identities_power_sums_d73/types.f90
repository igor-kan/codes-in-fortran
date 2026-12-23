module m_ni7_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: elem_sym_res_t
        integer :: order = 0
        real(dp) :: e(4) = 0.0_dp
        logical :: ok = .false.
    end type elem_sym_res_t
end module m_ni7_types
