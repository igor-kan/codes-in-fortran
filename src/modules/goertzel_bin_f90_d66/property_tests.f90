program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gz66_types
    use m_gz66_core
    use m_gz66_conc
    use m_gz66_inv
    implicit none
block
        real(dp) :: x(9), pw, en
        type(goertzel_res_t) :: g, d
        integer :: trial, i, k
        do trial = 1, 12
            do i = 1, 9
                x(i) = real(mod(29 * trial + 7 * i, 19) - 9, dp) / 2.5_dp
            end do
            pw = 0.0_dp
            do k = 0, 8
                g = goertzel_bin(x, k)
                d = dft_bin(x, k)
                if (abs(g%re - d%re) > 1.0e-10_dp) error stop 'goertzel real mismatch'
                if (abs(g%im - d%im) > 1.0e-10_dp) error stop 'goertzel imag mismatch'
                pw = pw + g%mag ** 2
            end do
            en = 9.0_dp * sum(x * x)
            call assert_close_dp(pw, en, 1.0e-9_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
