module m_lsq63_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lsq63_types
    implicit none
contains
    pure function normal_gap(a, b, res) result(g)
        real(dp), intent(in) :: a(:, :), b(:)
        type(lsqr_res_t), intent(in) :: res
        real(dp) :: g
        g = maxval(abs(matmul(transpose(a), matmul(a, res%x) - b)))
    end function normal_gap
end module m_lsq63_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lsq63_types
    use m_lsq63_core
    use m_lsq63_conc
    use m_lsq63_inv
    implicit none
block
        use m_lsq63_pt, only: normal_gap
        real(dp) :: a(4, 3), xt(3), b(4)
        type(lsqr_res_t) :: r
        integer :: i, j
        a = reshape([1.0_dp, 2.0_dp, 0.0_dp, 1.0_dp, &
            0.0_dp, 1.0_dp, 1.0_dp, 0.0_dp, &
            1.0_dp, 0.0_dp, 2.0_dp, 1.0_dp], [4, 3])
        xt = [1.0_dp, -1.0_dp, 2.0_dp]
        do i = 1, 4
            b(i) = 0.0_dp
            do j = 1, 3
                b(i) = b(i) + a(i, j) * xt(j)
            end do
        end do
        r = lsqr_solve(a, b, 1.0e-14_dp, 80)
        call assert_close_dp(maxval(abs(r%x - xt)), 0.0_dp, 1.0e-8_dp)
        call assert_close_dp(normal_gap(a, b, r), 0.0_dp, 1.0e-8_dp)
        if (r%iters < 1) error stop 'lsqr did not iterate'
        if (r%iters > 80) error stop 'lsqr exceeded iteration budget'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
