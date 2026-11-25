program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4_types
    use m_rk4_core
    use m_rk4_conc
    use m_rk4_inv
    implicit none
block
        real(dp) :: x, v, e0, e1
        integer :: k
        x = 2.0_dp; v = 1.0_dp
        e0 = 0.5_dp * (v*v + 4.0_dp*x*x)
        do k = 1, 100
            call rk4_step_harm(2.0_dp, 0.01_dp, x, v)
        end do
        e1 = 0.5_dp * (v*v + 4.0_dp*x*x)
        call assert_close_dp(e1, e0, 1.0e-5_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
