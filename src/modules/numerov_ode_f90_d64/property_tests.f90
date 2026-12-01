program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nv64_types
    use m_nv64_core
    use m_nv64_conc
    use m_nv64_inv
    implicit none
block
        type(numerov_res_t) :: r1, r2
        real(dp) :: e1, e2, h
        integer :: i, steps1, steps2
        h = 0.1_dp
        steps1 = 50
        steps2 = 100
        r1 = numerov_cos(1.0_dp, h, steps1)
        r2 = numerov_cos(1.0_dp, h / 2.0_dp, steps2)
        e1 = 0.0_dp
        e2 = 0.0_dp
        do i = 0, steps1
            e1 = max(e1, abs(r1%y(i) - cos(h * real(i, dp))))
        end do
        do i = 0, steps2
            e2 = max(e2, abs(r2%y(i) - cos(h / 2.0_dp * real(i, dp))))
        end do
        if (e1 <= 0.0_dp) error stop 'reference error vanished'
        if (e2 / e1 > 0.1_dp) error stop 'Numerov convergence order too low'
        call assert_close_dp(r2%y(0), 1.0_dp, 1.0e-14_dp)
        call assert_close_dp(r2%y(steps2), cos(h / 2.0_dp * real(steps2, dp)), 1.0e-6_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
