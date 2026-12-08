program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hl66_types
    use m_hl66_core
    use m_hl66_conc
    use m_hl66_inv
    implicit none
block
        real(dp) :: ref, e1, e2
        type(halley_res_t) :: r, r1, r2
        integer :: trial
        ref = sqrt(2.0_dp)
        do trial = 1, 9
            r = halley_solve(4, 1.1_dp + 0.2_dp * real(trial - 1, dp), 1.0e-14_dp, 40)
            if (.not. r%converged) error stop 'halley start failed'
            if (abs(r%root - ref) > 1.0e-11_dp) error stop 'halley wrong root'
            if (r%iters > 12) error stop 'halley convergence too slow'
        end do
        r1 = halley_solve(4, 2.5_dp, 1.0e-30_dp, 1)
        r2 = halley_solve(4, 2.5_dp, 1.0e-30_dp, 2)
        e1 = abs(r1%root - ref)
        e2 = abs(r2%root - ref)
        if (e2 > 0.25_dp * e1) error stop 'halley second step not cubic enough'
        r = halley_solve(4, 2.5_dp, 1.0e-30_dp, 4)
        if (abs(r%root - ref) > 1.0e-13_dp) error stop 'halley tail not exact'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
