program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lag24_types
    use m_lag24_core
    use m_lag24_conc
    use m_lag24_inv
    implicit none
block
        real(dp) :: xs(3), ys(3), got
        xs = [-1.0_dp, 0.0_dp, 2.0_dp]
        ys = 2.0_dp * xs * xs - xs + 3.0_dp
        got = lagrange_at(3, xs, ys, 1.0_dp)
        call assert_close_dp(got, 4.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
