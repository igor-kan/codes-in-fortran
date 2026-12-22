program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_prk72_types
    use m_prk72_core
    use m_prk72_conc
    use m_prk72_inv
    implicit none
real(dp) :: adj(2, 2), d, sumr
    type(pr_res_t) :: r
    integer :: trial
    adj = 0.0_dp
    adj(1, 2) = 1.0_dp
    adj(2, 2) = 1.0_dp
    do trial = 1, 4
        d = 0.5_dp + 0.15_dp * real(trial - 1, dp)
        r = pagerank_power(adj, d, 1.0e-13_dp, 500)
        if (r%n /= 2) error stop 'pagerank prop n'
        if (r%iterations < 1 .or. r%iterations > 500) error stop 'pagerank prop iters'
        if (r%residual > 1.0e-13_dp) error stop 'pagerank prop residual'
        sumr = r%ranks(1) + r%ranks(2)
        call assert_close_dp(sumr, 1.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%ranks(1), 0.5_dp * (1.0_dp - d), 1.0e-9_dp)
        call assert_close_dp(r%ranks(2), 0.5_dp * (1.0_dp + d), 1.0e-9_dp)
        if (r%ranks(1) <= 0.0_dp) error stop 'pagerank prop positivity'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
