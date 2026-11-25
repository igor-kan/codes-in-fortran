module m_jaceig_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: eig_summary_t
        integer :: dim
        real(dp) :: trace_err
    end type eig_summary_t
end module m_jaceig_types
