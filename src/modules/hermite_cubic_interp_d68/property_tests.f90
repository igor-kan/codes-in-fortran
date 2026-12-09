program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hct68_types
    use m_hct68_core
    use m_hct68_conc
    use m_hct68_inv
    implicit none
real(dp) :: x0, x1, y0, y1, d0, d1, xq, slope, c0
    integer :: trial
    do trial = 1, 8
        x0 = -1.0_dp + 0.2_dp * real(trial, dp)
        x1 = x0 + 1.5_dp
        slope = 0.5_dp * real(trial, dp) - 0.25_dp
        c0 = 1.0_dp + 0.1_dp * real(trial, dp)
        y0 = slope * x0 + c0
        y1 = slope * x1 + c0
        d0 = slope
        d1 = slope
        xq = x0 + 0.37_dp * (x1 - x0)
        call assert_close_dp(hermite_cubic(x0, x1, y0, y1, d0, d1, xq), slope * xq + c0, 1.0e-10_dp)
        call assert_close_dp(hermite_cubic(x0, x1, y0, y1, d0, d1, x0), y0, 1.0e-12_dp)
        call assert_close_dp(hermite_cubic(x0, x1, y0, y1, d0, d1, x1), y1, 1.0e-12_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
