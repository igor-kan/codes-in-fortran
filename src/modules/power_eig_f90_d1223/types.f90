module m_pwreig_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: eig_res_t
        real(dp) :: lambda_max
        integer :: iters
    end type eig_res_t
end module m_pwreig_types
