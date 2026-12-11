module m_crm69_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: catmull_res_t
        real(dp) :: value = 0.0_dp
        real(dp) :: t = 0.0_dp
    end type catmull_res_t
end module m_crm69_types
