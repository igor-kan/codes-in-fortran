program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sor1d_types
    use m_sor1d_core
    use m_sor1d_conc
    use m_sor1d_inv
    implicit none
block
        real(dp) :: u(4)
        call sor_laplace_1d(u, 4, 2.0_dp, 2.0_dp, 1.2_dp, 40)
        call assert_close_dp(u(2), 2.0_dp, 1.0e-9_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
