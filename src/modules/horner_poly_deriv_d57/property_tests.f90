program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_horn_types
    use m_horn_core
    use m_horn_conc
    use m_horn_inv
    implicit none
block
        real(dp) :: c(4), pv, pd
        c = [1.0_dp, 0.0_dp, 0.0_dp, 1.0_dp]
        call horner_val_deriv(c, 4, 2.0_dp, pv, pd)
        call assert_close_dp(pv, 9.0_dp, 1.0e-12_dp)
        call assert_close_dp(pd, 12.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
