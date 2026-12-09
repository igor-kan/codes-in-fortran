program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nvl68_types
    use m_nvl68_core
    use m_nvl68_conc
    use m_nvl68_inv
    implicit none
real(dp) :: xs(5), ys(5), xq, exact
    integer :: trial, i
    do trial = 1, 8
        do i = 1, 5
            xs(i) = real(i - 1, dp)
            ys(i) = 2.0_dp * xs(i) + 1.0_dp
        end do
        xq = -0.5_dp + 0.3_dp * real(trial, dp)
        exact = 2.0_dp * xq + 1.0_dp
        call assert_close_dp(neville_eval(xs, ys, xq), exact, 1.0e-9_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
