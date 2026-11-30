module m_vit63_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: viterbi_res_t
        integer, allocatable :: path(:)
        real(dp) :: score = -huge(1.0_dp)
    end type viterbi_res_t
end module m_vit63_types
