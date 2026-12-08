program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pw67_types
    use m_pw67_core
    use m_pw67_conc
    use m_pw67_inv
    implicit none
block
        real(dp) :: a(3, 3), a2(3, 3)
        type(power_res_t) :: r, r2
        integer :: trial
        a = reshape([6.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 5.0_dp, 1.0_dp, &
                     0.0_dp, 1.0_dp, 4.0_dp], [3, 3])
        do trial = 1, 6
            a2 = real(trial, dp) * a
            r = power_iteration(a2, 1.0e-12_dp, 2000)
            if (.not. r%converged) error stop 'power property did not converge'
            call assert_close_dp(r%resid, 0.0_dp, 1.0e-7_dp)
            r2 = power_iteration(a, 1.0e-12_dp, 2000)
            call assert_close_dp(r%lambda, real(trial, dp) * r2%lambda, 1.0e-7_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
