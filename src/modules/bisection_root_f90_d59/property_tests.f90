program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisect_types
    use m_bisect_core
    use m_bisect_conc
    use m_bisect_inv
    implicit none
block
        real(dp) :: r
        r = bisect_cuberoot(27.0_dp, 1.0_dp, 5.0_dp, 55)
        call assert_close_dp(r**3, 27.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
