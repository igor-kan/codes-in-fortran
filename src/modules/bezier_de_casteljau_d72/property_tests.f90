program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bez72_types
    use m_bez72_core
    use m_bez72_conc
    use m_bez72_inv
    implicit none
real(dp) :: ctrl(2, 3), t, omt, ex, ey, dxe, dye
    type(bezier_res_t) :: r
    integer :: trial
    ctrl(:, 1) = [0.0_dp, 0.0_dp]
    ctrl(:, 2) = [1.0_dp, 2.0_dp]
    ctrl(:, 3) = [2.5_dp, -0.5_dp]
    do trial = 1, 10
        t = real(trial, dp) / 11.0_dp
        omt = 1.0_dp - t
        ex = 2.0_dp * omt * t + 2.5_dp * t * t
        ey = 4.0_dp * omt * t - 0.5_dp * t * t
        dxe = 2.0_dp * omt + 3.0_dp * t
        dye = 4.0_dp * omt - 5.0_dp * t
        r = bezier_eval(ctrl, t)
        if (r%degree /= 2) error stop 'bezier prop degree'
        call assert_close_dp(r%p(1), ex, 1.0e-12_dp)
        call assert_close_dp(r%p(2), ey, 1.0e-12_dp)
        call assert_close_dp(r%d(1), dxe, 1.0e-12_dp)
        call assert_close_dp(r%d(2), dye, 1.0e-12_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
