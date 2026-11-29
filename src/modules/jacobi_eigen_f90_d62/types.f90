module m_jac62_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: jacobi_res_t
        real(dp), allocatable :: vals(:)
        real(dp), allocatable :: vecs(:, :)
        integer :: rotations = 0
    end type jacobi_res_t
end module m_jac62_types
