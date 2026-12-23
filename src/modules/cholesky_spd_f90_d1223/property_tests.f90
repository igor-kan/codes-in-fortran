program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chold_types
    use m_chold_core
    use m_chold_conc
    use m_chold_inv
    implicit none
block
        real(dp) :: a(2, 2), l(2, 2)
        a = reshape([9.0_dp, 3.0_dp, 3.0_dp, 5.0_dp], [2, 2])
        call cholesky_factor(2, a, l)
        call assert_close_dp(l(1, 1), 3.0_dp, 1.0e-12_dp)
        call assert_close_dp(l(2, 2), 2.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
