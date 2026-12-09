program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun68_types
    use m_hun68_core
    use m_hun68_conc
    use m_hun68_inv
    implicit none
type(heun_res_t) :: r
    real(dp) :: t0, t1, y0, e1, e2
    integer :: trial, n
    do trial = 1, 8
        t0 = -1.0_dp + 0.2_dp * real(trial, dp)
        t1 = t0 + 1.0_dp + 0.1_dp * real(trial, dp)
        y0 = 0.5_dp * real(trial, dp)
        r = heun_integrate(4, t0, t1, y0, 25)
        call assert_close_dp(r%y, y0 + (t1 - t0), 1.0e-12_dp)
    end do
    do trial = 1, 4
        n = 100 * 2 ** trial
        r = heun_integrate(2, 0.0_dp, 1.0_dp, 1.0_dp, n)
        e2 = abs(r%y - exp(-1.0_dp))
        r = heun_integrate(2, 0.0_dp, 1.0_dp, 1.0_dp, 2 * n)
        e1 = abs(r%y - exp(-1.0_dp))
        if (e1 > e2) error stop 'heun refinement not convergent'
        if (e1 > 0.3_dp * e2) error stop 'heun order too low'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
