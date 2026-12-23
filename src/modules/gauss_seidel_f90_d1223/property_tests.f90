program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gseid_types
    use m_gseid_core
    use m_gseid_conc
    use m_gseid_inv
    implicit none
block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([5.0_dp, 1.0_dp, 1.0_dp, 5.0_dp], [2, 2])
        b = [6.0_dp, 6.0_dp]
        call gauss_seidel_solve(2, a, b, x, 30)
        call assert_close_dp(x(1), 1.0_dp, 1.0e-10_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
