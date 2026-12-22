module m_ber72_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: bern_res_t
        real(dp) :: b = 0.0_dp
        integer :: n = 0
    end type bern_res_t
end module m_ber72_types
