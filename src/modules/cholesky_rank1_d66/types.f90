module m_ck66_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: chol_res_t
        real(dp), allocatable :: L(:, :)
        real(dp) :: resid = 0.0_dp
        logical :: ok = .false.
    end type chol_res_t
end module m_ck66_types
