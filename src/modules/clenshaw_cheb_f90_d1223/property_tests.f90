program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_clens_types
    use m_clens_core
    use m_clens_conc
    use m_clens_inv
    implicit none
block
        real(dp) :: c(3), got
        c = [0.5_dp, 1.0_dp, 2.0_dp]
        got = clenshaw_eval(3, c, 1.0_dp)
        call assert_close_dp(got, 3.5_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
