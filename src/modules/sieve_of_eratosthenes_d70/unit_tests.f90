program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_siv70_types
    use m_siv70_core
    use m_siv70_inv
    use m_siv70_val
    implicit none
type(sieve_res_t) :: r
    r = sieve_primes(30)
    if (r%count /= 10) error stop 'sieve count 30'
    if (r%limit /= 30) error stop 'sieve limit'
    if (size(r%primes) /= 10) error stop 'sieve size'
    if (r%primes(1) /= 2) error stop 'sieve first'
    if (r%primes(5) /= 11) error stop 'sieve mid'
    if (r%primes(10) /= 29) error stop 'sieve last'
    r = sieve_primes(2)
    if (r%count /= 1 .or. r%primes(1) /= 2) error stop 'sieve two'
    r = sieve_primes(1)
    if (r%count /= 0 .or. size(r%primes) /= 0) error stop 'sieve one'
    r = sieve_primes(97)
    if (r%primes(r%count) /= 97) error stop 'sieve 97'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
