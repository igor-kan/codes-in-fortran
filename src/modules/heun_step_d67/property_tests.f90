program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_he67_types
    use m_he67_core
    use m_he67_conc
    use m_he67_inv
    implicit none
block
        type(heun_res_t) :: rc, rf
        real(dp) :: exact, ec, ef
        integer :: trial
        exact = exp(1.0_dp)
        do trial = 1, 6
            rc = heun_integrate(1, 0.0_dp, 1.0_dp, 1.0_dp / real(40 * trial, dp), 40 * trial)
            rf = heun_integrate(1, 0.0_dp, 1.0_dp, 1.0_dp / real(80 * trial, dp), 80 * trial)
            ec = abs(rc%y - exact)
            ef = abs(rf%y - exact)
            if (ef > ec) error stop 'heun step halving did not help'
            if (ef > 1.0e-3_dp) error stop 'heun fine error too large'
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
