program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dc66_types
    use m_dc66_core
    use m_dc66_conc
    use m_dc66_inv
    implicit none
block
        real(dp) :: x(8), y(8), c(8), err, e0, e1
        type(dct_res_t) :: r, r2
        integer :: trial, i
        do trial = 1, 10
            do i = 1, 8
                x(i) = real(mod(13 * trial + 5 * i, 17) - 8, dp) / 3.0_dp
            end do
            r = dct_forward(x)
            y = dct_inverse(r%coeffs)
            err = maxval(abs(y - x))
            if (err > 1.0e-11_dp) error stop 'dct roundtrip failed'
            e0 = sum(x * x)
            e1 = r%energy
            call assert_close_dp(e1, e0, 1.0e-11_dp)
            r2 = dct_forward(2.0_dp * x)
            c = r2%coeffs - 2.0_dp * r%coeffs
            call assert_close_dp(maxval(abs(c)), 0.0_dp, 1.0e-11_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
