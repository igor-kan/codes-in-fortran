program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vd66_types
    use m_vd66_core
    use m_vd66_conc
    use m_vd66_inv
    implicit none
block
        real(dp) :: xs(4), coef(4), bs(4), val, err
        type(vander_res_t) :: r
        integer :: trial, i, k
        xs = [-1.0_dp, -0.2_dp, 0.6_dp, 1.7_dp]
        do trial = 1, 12
            do k = 1, 4
                coef(k) = real(mod(7 * trial + 3 * k, 11) - 5, dp) / 4.0_dp
            end do
            do i = 1, 4
                val = 0.0_dp
                do k = 4, 1, -1
                    val = val * xs(i) + coef(k)
                end do
                bs(i) = val
            end do
            r = vander_solve(xs, bs)
            err = 0.0_dp
            do k = 1, 4
                err = max(err, abs(r%c(k) - coef(k)))
            end do
            if (err > 1.0e-8_dp) error stop 'vandermonde coefficients lost'
            if (r%resid > 1.0e-9_dp) error stop 'vandermonde residual too large'
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
