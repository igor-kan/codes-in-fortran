program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_heun24_types
    use m_heun24_core
    use m_heun24_conc
    use m_heun24_inv
    implicit none
block
        real(dp) :: got
        got = heun_decay(2.0_dp, 3.0_dp, 0.005_dp, 100)
        call assert_close_dp(got, 3.0_dp * exp(-1.0_dp), 1.0e-4_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
