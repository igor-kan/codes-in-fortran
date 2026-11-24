program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4h_types
    use m_rk4h_core
    use m_rk4h_conc
    use m_rk4h_inv
    implicit none
block
        real(dp) :: n2
        n2 = rk4_harmonic_rad(2.0_dp, 1.0_dp, 0.02_dp, 100)
        call assert_close_dp(n2, 5.0_dp, 1.0e-7_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
