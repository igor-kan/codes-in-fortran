program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_welf24_types
    use m_welf24_core
    use m_welf24_conc
    use m_welf24_inv
    implicit none
block
        real(dp) :: x(5), mu, sv
        x = [2.0_dp, 4.0_dp, 4.0_dp, 4.0_dp, 6.0_dp]
        call welford_stats(5, x, mu, sv)
        call assert_close_dp(mu, 4.0_dp, 1.0e-12_dp)
        call assert_close_dp(sv, 2.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
