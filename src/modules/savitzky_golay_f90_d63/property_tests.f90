module m_sg63_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sg63_types
    implicit none
contains
    pure function symmetry_gap(coef) result(g)
        real(dp), intent(in) :: coef(:)
        real(dp) :: g
        integer :: i, n
        n = size(coef)
        g = 0.0_dp
        do i = 1, n
            g = max(g, abs(coef(i) - coef(n - i + 1)))
        end do
    end function symmetry_gap

    pure function weight_gap(coef) result(g)
        real(dp), intent(in) :: coef(:)
        real(dp) :: g
        g = abs(sum(coef) - 1.0_dp)
    end function weight_gap
end module m_sg63_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sg63_types
    use m_sg63_core
    use m_sg63_conc
    use m_sg63_inv
    implicit none
block
        use m_sg63_pt, only: symmetry_gap, weight_gap
        real(dp) :: y(13), want(13)
        type(sg_res_t) :: r
        integer :: h, p, i
        do h = 1, 3
            do p = 0, 3
                r = sg_smooth([1.0_dp, 2.0_dp, 4.0_dp, 7.0_dp, 3.0_dp, 6.0_dp, &
                    5.0_dp, 8.0_dp, 2.0_dp, 9.0_dp, 4.0_dp, 3.0_dp, 7.0_dp], h, p)
                call assert_close_dp(symmetry_gap(r%coef), 0.0_dp, 1.0e-11_dp)
                call assert_close_dp(weight_gap(r%coef), 0.0_dp, 1.0e-10_dp)
                if (size(r%coef) /= 2 * h + 1) error stop 'bad coefficient length'
            end do
        end do
        do i = 1, 13
            want(i) = 2.0_dp - 0.5_dp * real(i, dp) + 0.25_dp * real(i, dp)**2
        end do
        r = sg_smooth(want, 3, 2)
        do i = 4, 10
            call assert_close_dp(r%smoothed(i), want(i), 1.0e-9_dp)
        end do
        call assert_close_dp(r%smoothed(1), want(1), 0.0_dp)
        call assert_close_dp(r%smoothed(13), want(13), 0.0_dp)
        y = r%smoothed
        call assert_close_dp(sum(y), sum(want), 1.0e-9_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
