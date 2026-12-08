program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tz67_types
    use m_tz67_core
    use m_tz67_conc
    use m_tz67_inv
    implicit none
block
        type(trap_res_t) :: r, r2
        real(dp) :: a, b, exact, e1, e2, lin
        integer :: trial
        do trial = 1, 8
            a = -1.0_dp + 0.25_dp * real(trial, dp)
            b = a + 2.0_dp
            lin = (b - a) + 0.5_dp * (b * b - a * a)
            r = trapezoid(4, a, b, 3)
            call assert_close_dp(r%integral, lin, 1.0e-12_dp)
            exact = exp(b) - exp(a)
            r2 = trapezoid(2, a, b, 20)
            r = trapezoid(2, a, b, 4000)
            e1 = abs(r2%integral - exact)
            e2 = abs(r%integral - exact)
            if (e2 > e1) error stop 'trapezoid refinement did not improve'
            if (e2 > 1.0e-4_dp) error stop 'trapezoid fine error too large'
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
