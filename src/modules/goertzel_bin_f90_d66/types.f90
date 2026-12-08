module m_gz66_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: goertzel_res_t
        real(dp) :: re = 0.0_dp
        real(dp) :: im = 0.0_dp
        real(dp) :: mag = 0.0_dp
        real(dp) :: phase = 0.0_dp
    end type goertzel_res_t
end module m_gz66_types
