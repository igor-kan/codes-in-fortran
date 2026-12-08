program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_se67_types
    use m_se67_core
    use m_se67_conc
    use m_se67_inv
    implicit none
block
        type(secant_res_t) :: r
        real(dp) :: a, b
        integer :: trial
        do trial = 1, 8
            a = 0.5_dp + 0.1_dp * real(trial, dp)
            b = a + 1.0_dp
            r = secant(1, a, b, 1.0e-12_dp, 100)
            if (.not. r%converged) error stop 'secant property did not converge'
            if (r%resid > 1.0e-9_dp) error stop 'secant property residual too large'
            call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-9_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
