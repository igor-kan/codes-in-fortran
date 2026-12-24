program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hqr24_types
    use m_hqr24_core
    use m_hqr24_conc
    use m_hqr24_inv
    implicit none
block
        real(dp) :: a(3, 3), q(3, 3), r(3, 3), qtq(3, 3)
        a = reshape([2.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 3.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 4.0_dp], [3, 3])
        call hh_qr(3, 3, a, q, r)
        qtq = matmul(transpose(q), q)
        call assert_close_dp(qtq(1, 1) + qtq(2, 2) + qtq(3, 3), 3.0_dp, 1.0e-11_dp)
        call assert_close_dp(qtq(1, 2), 0.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
