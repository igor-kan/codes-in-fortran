program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mpw71_types
    use m_mpw71_core
    use m_mpw71_conc
    use m_mpw71_inv
    implicit none
type(mat2_t) :: A, LHS, RHS, T1, T2, P
    integer :: trial, m, n
    do trial = 1, 8
        A%a = reshape([1.0_dp, 0.5_dp * real(trial, dp), 0.25_dp, &
                       1.0_dp + 0.1_dp * real(trial, dp)], [2, 2])
        m = trial
        n = trial + 3
        LHS = mat2_mul(mat2_power(A, m), mat2_power(A, n))
        RHS = mat2_power(A, m + n)
        call assert_close_dp(maxval(abs(LHS%a - RHS%a)), 0.0_dp, 1.0e-7_dp)
        T1 = mat2_mul(A, mat2_power(A, m))
        T2 = mat2_power(A, m + 1)
        call assert_close_dp(maxval(abs(T1%a - T2%a)), 0.0_dp, 1.0e-7_dp)
        P = mat2_power(A, 0)
        call assert_close_dp(P%a(1, 1), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(P%a(2, 2), 1.0_dp, 1.0e-12_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
