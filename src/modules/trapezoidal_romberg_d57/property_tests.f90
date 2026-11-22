program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_romb_types
    use m_romb_core
    use m_romb_conc
    use m_romb_inv
    implicit none
block
        real(dp) :: got
        got = romberg_exp01(0.0_dp, 2.0_dp, 5)
        call assert_close_dp(got, exp(2.0_dp) - 1.0_dp, 1.0e-9_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
