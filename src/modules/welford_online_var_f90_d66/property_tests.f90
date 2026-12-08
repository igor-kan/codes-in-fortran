program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_wf66_types
    use m_wf66_core
    use m_wf66_conc
    use m_wf66_inv
    implicit none
block
        real(dp) :: v(12), shifted(12), scaled(12), mu, m2
        type(welford_t) :: w, ws, wsc, wl, wr
        integer :: trial, i
        do trial = 1, 10
            do i = 1, 12
                v(i) = real(mod(31 * trial + 13 * i, 23) - 11, dp) / 2.0_dp
            end do
            w = welford_stats(v)
            mu = sum(v) / 12.0_dp
            call assert_close_dp(w%mean, mu, 1.0e-12_dp)
            m2 = sum((v - w%mean) ** 2)
            call assert_close_dp(w%m2, m2, 1.0e-9_dp)
            call assert_close_dp(w%variance, m2 / 11.0_dp, 1.0e-10_dp)
            shifted = v + 3.5_dp
            ws = welford_stats(shifted)
            call assert_close_dp(ws%variance, w%variance, 1.0e-10_dp)
            call assert_close_dp(ws%mean, w%mean + 3.5_dp, 1.0e-11_dp)
            scaled = -2.5_dp * v
            wsc = welford_stats(scaled)
            call assert_close_dp(wsc%variance, 6.25_dp * w%variance, 1.0e-10_dp)
            wl = welford_stats(v(1:6))
            wr = welford_stats(v(7:12))
            w = welford_combine(wl, wr)
            call assert_close_dp(w%mean, mu, 1.0e-11_dp)
            call assert_close_dp(w%variance, m2 / 11.0_dp, 1.0e-10_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
