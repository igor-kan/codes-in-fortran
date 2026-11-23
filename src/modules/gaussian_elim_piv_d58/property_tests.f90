program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gepp_types
    use m_gepp_core
    use m_gepp_conc
    use m_gepp_inv
    implicit none
block
        real(dp) :: a(3, 3), b(3), x(3)
        a = reshape([2.0_dp,1.0_dp,1.0_dp, 1.0_dp,3.0_dp,2.0_dp, 1.0_dp,0.0_dp,2.0_dp], [3,3])
        b = [4.0_dp, 7.0_dp, 9.0_dp]
        call gepp_solve(a, b, x, 3)
        call assert_close_dp(dot_product(a(1,:), x), 4.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
