program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ja67_types
    use m_ja67_core
    use m_ja67_conc
    use m_ja67_inv
    implicit none
block
        real(dp) :: a(3, 3), b(3), err
        type(jacobi_res_t) :: r
        integer :: trial, i
        a = reshape([10.0_dp, 1.0_dp, 2.0_dp, 1.0_dp, 12.0_dp, 3.0_dp, &
                     2.0_dp, 3.0_dp, 15.0_dp], [3, 3])
        do trial = 1, 8
            do i = 1, 3
                b(i) = real(mod(17 * trial + 5 * i, 19) - 9, dp) / 2.0_dp
            end do
            r = jacobi_solve(a, b, 1.0e-12_dp, 2000)
            if (.not. r%converged) error stop 'jacobi property did not converge'
            call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
            err = maxval(abs(matmul(a, r%x) - b))
            call assert_close_dp(err, 0.0_dp, 1.0e-9_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
