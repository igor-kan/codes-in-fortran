program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_siv70_types
    use m_siv70_core
    use m_siv70_conc
    use m_siv70_inv
    implicit none
type(sieve_res_t) :: r
    integer :: trial, val, d, naive
    logical :: isp
    do trial = 1, 25
        r = sieve_primes(trial * 4)
        naive = 0
        do val = 2, trial * 4
            isp = .true.
            do d = 2, val - 1
                if (mod(val, d) == 0) then
                    isp = .false.
                    exit
                end if
            end do
            if (isp) naive = naive + 1
        end do
        if (r%count /= naive) error stop 'sieve prop count'
        if (size(r%primes) /= r%count) error stop 'sieve prop size'
        if (r%limit /= trial * 4) error stop 'sieve prop limit'
        if (r%count > 0 .and. r%primes(r%count) > trial * 4) error stop 'sieve prop bound'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
