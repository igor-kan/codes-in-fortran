module m_siv70_types
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
type :: sieve_res_t
        integer, allocatable :: primes(:)
        integer :: count = 0
        integer :: limit = 0
    end type sieve_res_t
end module m_siv70_types
