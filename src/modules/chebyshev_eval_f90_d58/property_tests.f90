program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chebf_types
    use m_chebf_core
    use m_chebf_conc
    use m_chebf_inv
    implicit none
block
        real(dp) :: v
        v = cheb_tk(6, -0.4_dp)
        if (abs(v) > 1.0000001_dp) error stop 'chebyshev bound exceeded'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
