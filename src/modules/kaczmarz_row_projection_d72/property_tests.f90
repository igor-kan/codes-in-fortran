program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_kcz72_types
    use m_kcz72_core
    use m_kcz72_conc
    use m_kcz72_inv
    implicit none
type(kacz_res_t) :: r, r2
    real(dp) :: A(2, 2), A2(2, 2), b(2), b2(2), xstar(2)
    integer :: trial
    do trial = 1, 8
        A = reshape([2.0_dp + 0.1_dp * real(trial, dp), -0.3_dp, &
                     0.5_dp, 1.5_dp + 0.05_dp * real(trial, dp)], [2, 2])
        xstar = [1.0_dp + 0.1_dp * real(trial, dp), -0.5_dp + 0.05_dp * real(trial, dp)]
        b = matmul(A, xstar)
        r = kaczmarz_solve(A, b, 300, 1.0e-11_dp)
        if (r%residual > 1.0e-10_dp) error stop 'kaczmarz prop residual'
        if (maxval(abs(r%x(1:2) - xstar)) > 1.0e-8_dp) error stop 'kaczmarz prop solution'
        A2 = 3.0_dp * A
        b2 = 3.0_dp * b
        r2 = kaczmarz_solve(A2, b2, 300, 1.0e-11_dp)
        if (r2%residual > 1.0e-10_dp) error stop 'kaczmarz prop scale residual'
        if (maxval(abs(r2%x(1:2) - xstar)) > 1.0e-8_dp) error stop 'kaczmarz prop scale solution'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
