program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ber72_types
    use m_ber72_core
    use m_ber72_conc
    use m_ber72_inv
    implicit none
type(bern_res_t) :: r
    real(dp) :: ref(0:10), sumv, binom
    integer :: n, k
    ref(0) = 1.0_dp
    do n = 1, 10
        sumv = 0.0_dp
        binom = 1.0_dp
        do k = 0, n - 1
            sumv = sumv + binom * ref(k)
            binom = binom * real(n + 1 - k, dp) / real(k + 1, dp)
        end do
        ref(n) = -sumv / real(n + 1, dp)
    end do
    do n = 0, 10
        r = bernoulli_number(n)
        if (r%n /= n) error stop 'bernoulli prop n'
        if (n == 1) then
            call assert_close_dp(r%b, 0.5_dp, 1.0e-8_dp)
        else
            call assert_close_dp(r%b, ref(n), 1.0e-8_dp)
        end if
        if (mod(n, 2) == 1 .and. n > 1) then
            call assert_close_dp(r%b, 0.0_dp, 1.0e-8_dp)
        end if
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
