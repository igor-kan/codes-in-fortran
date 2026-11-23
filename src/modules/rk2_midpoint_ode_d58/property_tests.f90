program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk2m_types
    use m_rk2m_core
    use m_rk2m_conc
    use m_rk2m_inv
    implicit none
block
        real(dp) :: e_coarse, e_fine, exact
        exact = exp(1.0_dp)
        e_coarse = abs(rk2_midpoint(1.0_dp, 1.0_dp, 0.1_dp, 10) - exact)
        e_fine = abs(rk2_midpoint(1.0_dp, 1.0_dp, 0.05_dp, 20) - exact)
        if (e_fine >= e_coarse * 0.35_dp) error stop 'rk2 convergence order violated'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
