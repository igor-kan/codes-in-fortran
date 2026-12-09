program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fwd68_types
    use m_fwd68_core
    use m_fwd68_conc
    use m_fwd68_inv
    implicit none
type(forward_res_t) :: r
    real(dp) :: ys(5), x0, h, xq, exact, c0, c1, c2, xi
    integer :: trial, i
    do trial = 1, 8
        c0 = -1.0_dp + 0.2_dp * real(trial, dp)
        c1 = 0.5_dp * real(trial, dp) - 1.0_dp
        c2 = 0.25_dp * real(trial, dp)
        x0 = -0.5_dp + 0.1_dp * real(trial, dp)
        h = 0.25_dp + 0.05_dp * real(trial, dp)
        do i = 1, 5
            xi = x0 + h * real(i - 1, dp)
            ys(i) = c0 + c1 * xi + c2 * xi * xi
        end do
        xq = x0 + h * (1.3_dp + 0.1_dp * real(trial, dp))
        exact = c0 + c1 * xq + c2 * xq * xq
        r = forward_eval(x0, h, ys, xq)
        call assert_close_dp(r%value, exact, 1.0e-9_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
