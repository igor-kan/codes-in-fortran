program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_we64_types
    use m_we64_core
    use m_we64_conc
    use m_we64_inv
    implicit none
block
        real(dp) :: partial(12), ratios(6), total, rho, expected
        type(wynn_res_t) :: r
        integer :: i, k
        ratios = [-0.8_dp, -0.4_dp, 0.25_dp, 0.5_dp, 0.7_dp, 0.9_dp]
        do k = 1, 6
            rho = ratios(k)
            total = 0.0_dp
            do i = 1, 12
                total = total + rho ** (i - 1)
                partial(i) = total
            end do
            expected = 1.0_dp / (1.0_dp - rho)
            r = wynn_epsilon(partial)
            call assert_close_dp(r%value, expected, 1.0e-7_dp)
            call assert_close_dp(abs(r%value - expected), 0.0_dp, abs(partial(12) - expected))
            if (r%order < 2) error stop 'no even-order extrapolant'
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
