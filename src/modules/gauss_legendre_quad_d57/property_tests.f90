program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gl3_types
    use m_gl3_core
    use m_gl3_conc
    use m_gl3_inv
    implicit none
block
        real(dp) :: s1, s2, full
        s1 = gl3_integrate_p4(-1.0_dp, 0.5_dp)
        s2 = gl3_integrate_p4(0.5_dp, 2.0_dp)
        full = gl3_integrate_p4(-1.0_dp, 2.0_dp)
        call assert_close_dp(s1 + s2, full, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
