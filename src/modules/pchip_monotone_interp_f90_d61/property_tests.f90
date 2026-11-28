program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pchip_types
    use m_pchip_core
    use m_pchip_conc
    use m_pchip_inv
    implicit none
block
        real(dp) :: xk(5), yk(5), xq, prev, cur
        integer :: j
        xk = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp]
        yk = [0.0_dp, 0.0_dp, 1.0_dp, 3.0_dp, 6.0_dp]
        prev = pchip_eval(xk, yk, 0.0_dp)
        do j = 1, 40
            xq = 0.1_dp * real(j, dp)
            cur = pchip_eval(xk, yk, xq)
            if (cur < prev - 1.0e-12_dp) error stop 'monotonicity violated'
            if (cur < -1.0e-12_dp .or. cur > 6.0_dp + 1.0e-12_dp) error stop 'range violated'
            prev = cur
        end do
        call assert_close_dp(pchip_eval(xk, yk, 4.0_dp), 6.0_dp, 1.0e-14_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
