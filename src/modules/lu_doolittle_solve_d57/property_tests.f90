program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_doolu_types
    use m_doolu_core
    use m_doolu_conc
    use m_doolu_inv
    implicit none
block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([3.0_dp, 1.0_dp, 2.0_dp, 4.0_dp], [2, 2])
        b = [7.0_dp, 9.0_dp]
        call lu_solve(a, b, x, 2)
        call assert_close_dp(dot_product(a(2,:), x), 9.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
