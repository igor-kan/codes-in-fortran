program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gsqr_types
    use m_gsqr_core
    use m_gsqr_conc
    use m_gsqr_inv
    implicit none
block
        real(dp) :: a(3, 2), q(3, 2), r(2, 2)
        a = reshape([3.0_dp, 4.0_dp, 0.0_dp, 0.0_dp, 0.0_dp, 5.0_dp], [3, 2])
        call mgs_qr_3x2(a, q, r)
        call assert_close_dp(sum(q(:, 1)**2), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(sum(q(:, 2)**2), 1.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
