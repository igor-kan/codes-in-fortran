program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ludcp_types
    use m_ludcp_core
    use m_ludcp_conc
    use m_ludcp_inv
    implicit none
block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        b = [7.0_dp, 10.0_dp]
        call lu_solve(2, a, b, x)
        call assert_close_dp(x(1), 1.0_dp, 1.0e-11_dp)
        call assert_close_dp(x(2), 2.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
