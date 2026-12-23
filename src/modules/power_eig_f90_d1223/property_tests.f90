program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwreig_types
    use m_pwreig_core
    use m_pwreig_conc
    use m_pwreig_inv
    implicit none
block
        real(dp) :: a(3, 3), lam, v(3)
        a = reshape([4.0_dp, 1.0_dp, 0.0_dp, &
                     1.0_dp, 4.0_dp, 1.0_dp, &
                     0.0_dp, 1.0_dp, 4.0_dp], [3, 3])
        call power_dom_eig(3, a, 60, lam, v)
        call assert_close_dp(lam, 4.0_dp + sqrt(2.0_dp), 1.0e-9_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
