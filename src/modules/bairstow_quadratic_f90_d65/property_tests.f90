program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bs65_types
    use m_bs65_core
    use m_bs65_conc
    use m_bs65_inv
    implicit none
real(dp) :: a(3)
    type(bairstow_res_t) :: r
    a = [1.0_dp, -3.0_dp, 2.0_dp]
    r = bairstow_factor(a, -2.5_dp, 1.5_dp, 1.0e-12_dp, 80)
    if (.not. r%converged) error stop 'quadratic divisor not found'
    call assert_close_dp(r%u, -3.0_dp, 1.0e-7_dp)
    call assert_close_dp(r%v, 2.0_dp, 1.0e-7_dp)

    block
        real(dp) :: q(5)
        type(bairstow_res_t) :: w
        integer :: k
        q = [1.0_dp, -4.0_dp, 4.0_dp, -4.0_dp, 3.0_dp]
        do k = 1, 6
            w = bairstow_factor(q, 0.02_dp * real(k, dp), 1.05_dp - 0.02_dp * real(k, dp), 1.0e-11_dp, 120)
            if (.not. w%converged) error stop 'quartic factor not found'
            call assert_close_dp(w%resid, 0.0_dp, 1.0e-8_dp)
            call assert_close_dp(bairstow_remainder(q, w%u, w%v), 0.0_dp, 1.0e-8_dp)
            call assert_close_dp(w%u, 0.0_dp, 1.0e-6_dp)
            call assert_close_dp(w%v, 1.0_dp, 1.0e-6_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
