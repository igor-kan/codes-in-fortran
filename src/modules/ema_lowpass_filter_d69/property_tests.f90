program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ema69_types
    use m_ema69_core
    use m_ema69_conc
    use m_ema69_inv
    implicit none
type(ema_res_t) :: r
    real(dp) :: xs(12), c, alpha, lo, hi
    integer :: trial, i
    do trial = 1, 6
        c = -2.0_dp + 0.75_dp * real(trial, dp)
        alpha = 0.1_dp * real(trial, dp) + 0.1_dp
        do i = 1, 12
            xs(i) = c
        end do
        r = ema_filter(xs, alpha)
        call assert_close_dp(r%last, c, 1.0e-10_dp)
        lo = huge(1.0_dp)
        hi = -huge(1.0_dp)
        do i = 1, 12
            xs(i) = sin(0.3_dp * real(trial * i, dp))
            lo = min(lo, xs(i))
            hi = max(hi, xs(i))
        end do
        r = ema_filter(xs, alpha)
        if (r%last < lo - 1.0e-12_dp) error stop 'ema below band'
        if (r%last > hi + 1.0e-12_dp) error stop 'ema above band'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
