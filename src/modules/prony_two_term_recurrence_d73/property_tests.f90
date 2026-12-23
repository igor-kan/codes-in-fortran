program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pr7_types
    use m_pr7_core
    use m_pr7_conc
    use m_pr7_inv
    implicit none
type(prony_res_t) :: r
    real(dp) :: seq(5), r1, r2, c1, c2
    integer :: trial, n
    do trial = 1, 6
        r1 = 0.5_dp + 0.4_dp * real(trial, dp)
        r2 = 2.5_dp + 0.3_dp * real(trial, dp)
        c1 = 1.0_dp + 0.2_dp * real(trial, dp)
        c2 = -0.7_dp + 0.1_dp * real(trial, dp)
        do n = 0, 4
            seq(n + 1) = c1 * (r1 ** n) + c2 * (r2 ** n)
        end do
        r = prony_fit2(seq)
        if (.not. r%ok) error stop 'prony prop ok'
        call assert_close_dp(r%a1, r1 + r2, 1.0e-9_dp)
        call assert_close_dp(r%a2, -r1 * r2, 1.0e-9_dp)
        call assert_close_dp(r%residual, 0.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%next_val, seq(5), 1.0e-9_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
