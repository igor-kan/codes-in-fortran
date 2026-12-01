program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_br64_types
    use m_br64_core
    use m_br64_conc
    use m_br64_inv
    implicit none
block
        real(dp) :: x0(2), f(2)
        type(broyden_res_t) :: r
        integer :: k
        do k = 1, 8
            x0(1) = 1.5_dp + 0.1_dp * real(k, dp)
            x0(2) = 3.5_dp + 0.1_dp * real(k, dp)
            r = broyden_solve(x0, 1.0e-12_dp, 80)
            call broyden_f(r%x, f)
            call assert_close_dp(maxval(abs(f)), 0.0_dp, 1.0e-9_dp)
            call assert_close_dp(r%x(1) * r%x(1), r%x(2), 1.0e-8_dp)
            call assert_close_dp(r%x(1) + r%x(2), 6.0_dp, 1.0e-8_dp)
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
