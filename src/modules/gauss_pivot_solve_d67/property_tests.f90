program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gs67_types
    use m_gs67_core
    use m_gs67_conc
    use m_gs67_inv
    implicit none
block
        real(dp) :: a(3, 3), b(3), err
        type(gauss_res_t) :: r
        integer :: trial, i
        a = reshape([8.0_dp, 1.0_dp, 2.0_dp, 1.0_dp, 9.0_dp, 3.0_dp, &
                     2.0_dp, 3.0_dp, 10.0_dp], [3, 3])
        do trial = 1, 8
            do i = 1, 3
                b(i) = real(mod(23 * trial + 7 * i, 21) - 10, dp) / 3.0_dp
            end do
            r = gauss_solve(a, b)
            if (.not. r%ok) error stop 'gauss property solve failed'
            err = maxval(abs(matmul(a, r%x) - b))
            call assert_close_dp(err, 0.0_dp, 1.0e-10_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
