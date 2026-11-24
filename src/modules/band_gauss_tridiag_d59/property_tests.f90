program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bgauss_types
    use m_bgauss_core
    use m_bgauss_conc
    use m_bgauss_inv
    implicit none
block
        real(dp) :: dg(3), of(2), rh(3), x(3)
        dg = [6.0_dp, 6.0_dp, 6.0_dp]; of = [2.0_dp, 2.0_dp]; rh = [10.0_dp, 20.0_dp, 22.0_dp]
        call ldlt_tridiag(dg, of, rh, x, 3)
        call assert_close_dp(dg(1)*x(1) + of(1)*x(2), 10.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
