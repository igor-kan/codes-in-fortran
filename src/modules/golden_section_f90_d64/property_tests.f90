program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gs64_types
    use m_gs64_core
    use m_gs64_conc
    use m_gs64_inv
    implicit none
block
        type(golden_res_t) :: r
        real(dp) :: xv, fv, best
        integer :: i
        r = golden_minimize(quartic, -3.0_dp, 3.0_dp, 1.0e-11_dp, 300)
        best = huge(1.0_dp)
        do i = 0, 3000
            xv = -3.0_dp + 6.0_dp * real(i, dp) / 3000.0_dp
            fv = quartic(xv)
            if (fv < best) best = fv
        end do
        if (r%fmin > best + 1.0e-6_dp) error stop 'minimiser worse than dense grid'
        call assert_close_dp(quartic(r%xmin), r%fmin, 1.0e-12_dp)
        call assert_close_dp(r%fmin, best, 1.0e-3_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
