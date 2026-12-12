module m_siv70_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_siv70_types
    use m_siv70_err
    use m_siv70_ifc
    implicit none
contains
pure function sieve_primes(n) result(res)
        integer, intent(in) :: n
        type(sieve_res_t) :: res
        logical, allocatable :: is_prime(:)
        integer :: i, j, k
        res%limit = n
        if (n < 2) then
            allocate(res%primes(0))
            res%count = 0
            return
        end if
        allocate(is_prime(n))
        is_prime = .true.
        is_prime(1) = .false.
        i = 2
        do while (i * i <= n)
            if (is_prime(i)) then
                j = i * i
                do while (j <= n)
                    is_prime(j) = .false.
                    j = j + i
                end do
            end if
            i = i + 1
        end do
        k = count(is_prime)
        allocate(res%primes(k))
        k = 0
        do i = 2, n
            if (is_prime(i)) then
                k = k + 1
                res%primes(k) = i
            end if
        end do
        res%count = k
    end function sieve_primes

    pure function sieve_demo() result(s)
        real(dp) :: s
        type(sieve_res_t) :: r
        r = sieve_primes(50)
        s = real(r%count, dp) + real(sum(r%primes), dp) * 0.001_dp
    end function sieve_demo
end module m_siv70_core
