module m_vlet_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: phase_pt_t
        real(dp) :: pos
        real(dp) :: vel
    end type phase_pt_t
end module m_vlet_types
