module m_dkr_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function eval_quartic(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x ** 4 - 5.0_dp * x ** 2 + 4.0_dp
    end function eval_quartic
end module m_dkr_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dkr_types
    use m_dkr_core
    use m_dkr_conc
    use m_dkr_inv
    implicit none
block
        use m_dkr_pt_fn
        real(dp) :: c(5)
        type(dkr_res_t) :: r
        complex(dp) :: total
        integer :: i, j
        logical :: paired
        c = [1.0_dp, 0.0_dp, -5.0_dp, 0.0_dp, 4.0_dp]
        r = durand_kerner(c, 1.0e-13_dp, 1000)
        if (r%degree /= 4) error stop 'quartic degree mismatch'
        total = (0.0_dp, 0.0_dp)
        do i = 1, r%degree
            total = total + r%roots(i)
            call assert_close_dp(eval_quartic(real(r%roots(i), dp)), 0.0_dp, 1.0e-6_dp)
        end do
        call assert_close_dp(real(total, dp), 0.0_dp, 1.0e-7_dp)
        call assert_close_dp(aimag(total), 0.0_dp, 1.0e-7_dp)
        do i = 1, r%degree
            paired = .false.
            do j = 1, r%degree
                if (abs(r%roots(j) - conjg(r%roots(i))) < 1.0e-6_dp) paired = .true.
            end do
            if (.not. paired) error stop 'conjugate symmetry missing'
        end do
        if (r%iters < 1 .or. r%iters > 1000) error stop 'iteration count invalid'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
