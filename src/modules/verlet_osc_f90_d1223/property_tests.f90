program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vlet_types
    use m_vlet_core
    use m_vlet_conc
    use m_vlet_inv
    implicit none
block
        real(dp) :: x, v, e0, e1
        integer :: k
        x = 1.0_dp; v = 2.0_dp
        e0 = 0.5_dp * (v*v + x*x)
        do k = 1, 200
            call verlet_step(1.0_dp, 0.05_dp, x, v)
        end do
        e1 = 0.5_dp * (v*v + x*x)
        call assert_close_dp(e1, e0, 5.0e-3_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
