program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gl7_types
    use m_gl7_core
    use m_gl7_conc
    use m_gl7_inv
    implicit none
type(quad2d_res_t) :: r
    real(dp) :: a, b, c, d, ex, ey
    integer :: trial
    do trial = 1, 6
        a = -1.0_dp + 0.3_dp * real(trial, dp)
        b = 1.0_dp + 0.6_dp * real(trial, dp)
        c = 0.2_dp * real(trial, dp)
        d = 0.8_dp + 0.4_dp * real(trial, dp)
        ex = 0.5_dp * (b * b - a * a)
        ey = 0.5_dp * (d * d - c * c)
        r = quad2d_tensor(quad_f_xy, a, b, c, d)
        if (.not. r%ok) error stop 'quad2d prop ok'
        call assert_close_dp(r%value, ex * ey, 1.0e-12_dp)
        ex = (b ** 3 - a ** 3) / 3.0_dp
        ey = (d ** 3 - c ** 3) / 3.0_dp
        r = quad2d_tensor(quad_f_x2y2, a, b, c, d)
        call assert_close_dp(r%value, ex * ey, 1.0e-12_dp)
        r = quad2d_tensor(quad_f_one, a, b, c, d)
        call assert_close_dp(r%value, (b - a) * (d - c), 1.0e-12_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
