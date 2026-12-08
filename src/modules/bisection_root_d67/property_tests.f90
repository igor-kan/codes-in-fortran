program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bi67_types
    use m_bi67_core
    use m_bi67_conc
    use m_bi67_inv
    implicit none
block
        type(bisect_res_t) :: r
        real(dp) :: lo, hi
        integer :: trial
        do trial = 1, 6
            lo = -1.0_dp + 0.2_dp * real(trial, dp)
            hi = lo + 3.0_dp
            r = bisection(3, lo, hi, 1.0e-8_dp, 300)
            if (.not. r%converged) error stop 'bisection failed to converge'
            if (r%resid > 1.0e-6_dp) error stop 'bisection residual too large'
            call assert_close_dp(r%root, 1.5213797068045676_dp, 1.0e-6_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
