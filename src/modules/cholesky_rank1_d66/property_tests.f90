program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ck66_types
    use m_ck66_core
    use m_ck66_conc
    use m_ck66_inv
    implicit none
block
        real(dp) :: m(3, 3), a(3, 3), v(3), diff
        type(chol_res_t) :: f, u, d
        integer :: trial, i, j, seed
        seed = 7
        do trial = 1, 10
            do j = 1, 3
                do i = 1, 3
                    seed = mod(seed * 53 + 29, 1009)
                    m(i, j) = real(mod(seed, 13) - 6, dp) / 2.0_dp
                end do
            end do
            a = matmul(m, transpose(m))
            do i = 1, 3
                a(i, i) = a(i, i) + 3.0_dp
            end do
            f = chol_factor(a)
            if (.not. f%ok) error stop 'random cholesky failed'
            call assert_close_dp(f%resid, 0.0_dp, 1.0e-10_dp)
            do j = 1, 3
                do i = 1, j - 1
                    if (abs(f%L(i, j)) > 1.0e-12_dp) error stop 'factor not lower triangular'
                end do
            end do
            v = [0.3_dp, -0.4_dp, 0.2_dp]
            u = chol_update(a, f%L, v, 1.0_dp)
            if (.not. u%ok) error stop 'random update failed'
            call assert_close_dp(u%resid, 0.0_dp, 1.0e-9_dp)
            d = chol_update(a, u%L, v, -1.0_dp)
            if (.not. d%ok) error stop 'random downdate failed'
            diff = maxval(abs(d%L - f%L))
            if (diff > 1.0e-8_dp) error stop 'rank-one roundtrip lost the factor'
            u = chol_update(a, f%L, [0.0_dp, 0.0_dp, 0.0_dp], 1.0_dp)
            if (maxval(abs(u%L - f%L)) > 1.0e-13_dp) error stop 'zero update changed factor'
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
