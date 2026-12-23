module m_clens_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: cheb_series_t
        integer :: deg
        real(dp) :: x_eval
    end type cheb_series_t
end module m_clens_types
