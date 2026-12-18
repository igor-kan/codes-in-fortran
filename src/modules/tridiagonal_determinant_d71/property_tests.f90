program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tdd71_types
    use m_tdd71_core
    use m_tdd71_conc
    use m_tdd71_inv
    implicit none
type(tridiag_res_t) :: r
    integer :: trial
    real(dp) :: d1, d2, d3, l1, l2, u1, u2, expected
    real(dp) :: di(3), lo(2), up(2), di2(3), lo2(2), up2(2)
    do trial = 1, 20
        d1 = real(mod(trial, 5), dp) + 1.0_dp
        d2 = real(mod(2 * trial, 7), dp) + 2.0_dp
        d3 = real(mod(3 * trial, 4), dp) + 0.5_dp
        l1 = real(trial, dp) * 0.25_dp
        l2 = -0.1_dp * real(trial, dp)
        u1 = 0.5_dp - 0.05_dp * real(trial, dp)
        u2 = 0.2_dp * real(trial, dp)
        di = [d1, d2, d3]
        lo = [l1, l2]
        up = [u1, u2]
        r = tridiag_det(lo, di, up)
        expected = d1 * d2 * d3 - d1 * l2 * u2 - l1 * u1 * d3
        call assert_close_dp(r%determinant, expected, 1.0e-9_dp)
        if (r%n /= 3) error stop 'tridiag prop n'
        if (r%empty) error stop 'tridiag prop empty'
        di2 = 2.0_dp * di
        lo2 = 2.0_dp * lo
        up2 = 2.0_dp * up
        r = tridiag_det(lo2, di2, up2)
        call assert_close_dp(r%determinant, 8.0_dp * expected, 1.0e-8_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
